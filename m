From: "xokdvium" <xokdvium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lib/tests/strings.sh: accept Nix and Lix error wording
Date: Wed, 14 Oct 2026 23:31:35 +0000
Message-ID: <574183.rc4277383432@nixpkgs.nixlore.dev>
In-Reply-To: <574183.patch.355f7e1e06e3@nixpkgs.nixlore.dev>
References: <574183@nixpkgs.nixlore.dev> <574183.patch.355f7e1e06e3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574183#discussion_r4277383432
X-GitHub-Login: xokdvium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/ci/OWNERS b/ci/OWNERS
> @@ -48,6 +48,10 @@
>  /lib/options.nix            @infinisil @roberth @hsjobeki @llakala
>  /lib/tests/modules.sh       @infinisil @roberth @hsjobeki
>  /lib/tests/modules          @infinisil @roberth @hsjobeki
> +## Libraries / Nix-implementation-dependent tests
> +/lib/tests/release.nix       @NixOS/lix-maintainers
> +/lib/tests/test-with-nix.nix @NixOS/lix-maintainers
> +/lib/tests/strings.sh        @NixOS/lix-maintainers

FWIW I'm in favor of getting notifications here too (either directly or for the whole nix team). Although I'm pretty sure you know how the latter would turn out in practice.

Lib tests have indeed been a pain in the butt before.
