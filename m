From: "marcusramberg" <marcusramberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] perlPackages: bulk security updates
Date: Wed, 28 Oct 2026 18:09:40 +0000
Message-ID: <580162.rc4404328535@nixpkgs.nixlore.dev>
In-Reply-To: <580162.patch.36c8c4f993b8@nixpkgs.nixlore.dev>
References: <580162@nixpkgs.nixlore.dev> <580162.patch.36c8c4f993b8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580162#discussion_r4404328535
X-GitHub-Login: marcusramberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
> @@ -25966,20 +25967,11 @@ with self;
> [...]
>    NetIDNEncode = buildPerlModule {
>      pname = "Net-IDN-Encode";
> -    version = "2.500";
> +    version = "2.590";
>      src = fetchurl {
> -      url = "mirror://cpan/authors/id/C/CF/CFAERBER/Net-IDN-Encode-2.500.tar.gz";
> -      hash = "sha256-VUU2M+P/JM4yWzS8LIFXuYWZYqMatc8ov3zMHJs6Pqo=";
> +      url = "mirror://cpan/authors/id/P/PJ/PJCJ/Net-IDN-Encode-2.590-TRIAL.tar.gz";

TRIAL? 😊
