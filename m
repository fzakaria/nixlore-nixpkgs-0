From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/32] llvmPackages.*: enable strict Deps, enable structuredAttrs
Date: Mon, 24 Aug 2026 23:05:10 +0000
Message-ID: <553112.c5402681555@nixpkgs.nixlore.dev>
In-Reply-To: <553112@nixpkgs.nixlore.dev>
References: <553112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553112#issuecomment-5402681555
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This is quite a bit better. What is concerning though, is that `dust` failed to build because `rustc` failed to build. I'm attaching the build log and probably won't have the time to debug further, but I remain available to rerun the builds etc. [rustc.txt](https://github.com/user-attachments/files/31396232/rustc.txt)

Thanks for testing! There is maybe some chance this is a `rustc` 1.98.0 + darwin issue? `master` / `staging-next` are only up to 1.97.1. Well, I can hope :)
