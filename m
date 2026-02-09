From: "liberodark" <liberodark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lux-cli: 0.25.1 -> 0.25.2
Date: Mon, 09 Feb 2026 20:15:12 +0000
Message-ID: <488556.c3873610235@nixpkgs.nixlore.dev>
In-Reply-To: <488556@nixpkgs.nixlore.dev>
References: <488556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488556#issuecomment-3873610235
X-GitHub-Login: liberodark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Hmm, the `x86_64-darwin` seems strange. The linker can't find the Lua symbols. No idea why it would work for `aarch64-darwin` and not for `x86_64-darwin`.
> 
> It's unlikely to be caused by this PR - Perhaps something is broken on `x86_64-darwin` (pkg-config or Lua)? 🤔

Hi,

You can ask @GaetanLepage for Darwin build.
If he have time to check.

Best Regards
