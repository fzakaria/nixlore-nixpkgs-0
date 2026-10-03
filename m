From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitMinimal: enable rust support
Date: Sat, 03 Oct 2026 00:33:32 +0000
Message-ID: <567405.rc4170927985@nixpkgs.nixlore.dev>
In-Reply-To: <567405.rc4170817593@nixpkgs.nixlore.dev>
References: <567405@nixpkgs.nixlore.dev> <567405.rc4170817593@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567405#discussion_r4170927985
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/hatch-vcs/default.nix b/pkgs/development/python-modules/hatch-vcs/default.nix
> @@ -6,6 +6,9 @@
>    gitMinimal,
>    hatchling,
>    setuptools-scm,
> +
> +  doCheck ? false, # `gitMinimal` for tests depends on Rust, which depends on LLVM, which depends on `hatch-vcs`. So, disable tests by default to easily break the cycle.
> +  hatch-vcs,

I forgot that this was a thing I could do. Feel free to submit a follow-up.
