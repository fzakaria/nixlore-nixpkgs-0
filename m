From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lib/tests/strings.sh: accept Nix and Lix error wording
Date: Thu, 15 Oct 2026 00:37:11 +0000
Message-ID: <574183.rc4277774478@nixpkgs.nixlore.dev>
In-Reply-To: <574183.rc4277383432@nixpkgs.nixlore.dev>
References: <574183@nixpkgs.nixlore.dev> <574183.rc4277383432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574183#discussion_r4277774478
X-GitHub-Login: RaitoBezarius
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

Done, added you because I didn't find a team for the Nix team? Feel free to correct me if I'm wrong.
