From: "LunNova" <LunNova@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bcc: remove refs to LLVM static libs that bloated closure
Date: Sun, 04 Oct 2026 10:27:53 +0000
Message-ID: <562660.c5979023824@nixpkgs.nixlore.dev>
In-Reply-To: <562660@nixpkgs.nixlore.dev>
References: <562660@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562660#issuecomment-5979023824
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't think nuking unwanted refs to a store path like this is a stopgap - this is done frequently in nixpkgs - and don't see how it's related to deciding whether to have dynamically or statically linked bcc.

Don't afaik think anyone is working on fixing the .dev / .lib split for static and shared libs properly. Until that's fixed, dynamic linking against LLVM will still result in huge static libs in the closure.
