From: "GraysonTinker" <GraysonTinker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] crash-utility: init at 9.0.2
Date: Mon, 15 Jun 2026 04:09:57 +0000
Message-ID: <531858.rc3410986469@nixpkgs.nixlore.dev>
In-Reply-To: <531858.patch.1c0f094ea2cd@nixpkgs.nixlore.dev>
References: <531858@nixpkgs.nixlore.dev> <531858.patch.1c0f094ea2cd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531858#discussion_r3410986469
X-GitHub-Login: GraysonTinker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cr/crash-utility/package.nix b/pkgs/by-name/cr/crash-utility/package.nix
> @@ -0,0 +1,91 @@
> [...]
> +      A self-contained tool that can be used to investigate either live
> +      systems or kernel core dumps created from dump creation facilities
> +      such as kdump, kvmdump, xendump, netdump, diskdump and others.
> +    '';
> +    homepage = "https://crash-utility.github.io/";
> +    license = lib.licenses.gpl2Plus;
> +    mainProgram = "crash";
> +    maintainers = [ ];

New packages without maintainers are not accepted; please add yourself in a separate commit by following the instructions in [maintainers/README.md](https://github.com/NixOS/nixpkgs/tree/master/maintainers/README.md). (Please add it as the first commit in this PR instead of in another PR.)
