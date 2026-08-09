From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.beziers: fix pythonImportsCheck, use finalAttrs, tag
Date: Sun, 09 Aug 2026 11:04:32 +0000
Message-ID: <550631.c5231174183@nixpkgs.nixlore.dev>
In-Reply-To: <550631@nixpkgs.nixlore.dev>
References: <550631@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550631#issuecomment-5231174183
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`toPythonModule` / `toPythonApplication` doesn't do that much, it doesn't add `pythonImportsCheckHook` as far as I can see (and I tested with a random package).
