From: "LunNova" <LunNova@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bcc: remove refs to LLVM static libs that bloated closure
Date: Sun, 13 Sep 2026 20:46:09 +0000
Message-ID: <562660.c5656016524@nixpkgs.nixlore.dev>
In-Reply-To: <562660@nixpkgs.nixlore.dev>
References: <562660@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562660#issuecomment-5656016524
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't want to split into shared/static. Shared would be better, (with `pkgsStatic.bcc` still being static) but LLVM needs its static libs to live in .dev and not .lib or that leaves us with the large closure size this tries to fix.
Will add disallowedReferences.
