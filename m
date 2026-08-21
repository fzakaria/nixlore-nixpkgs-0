From: "jopejoe1" <jopejoe1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] email: fix version, modernize
Date: Fri, 21 Aug 2026 06:27:41 +0000
Message-ID: <547249.rc3827827861@nixpkgs.nixlore.dev>
In-Reply-To: <547249.patch.40a7b8f561d6@nixpkgs.nixlore.dev>
References: <547249@nixpkgs.nixlore.dev> <547249.patch.40a7b8f561d6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547249#discussion_r3827827861
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/em/email/package.nix b/pkgs/by-name/em/email/package.nix
> @@ -6,37 +6,28 @@
> [...]
> -  eMailSrc = fetchFromGitHub {
> -    owner = "deanproxy";
> -    repo = "eMail";
> -    rev = "7d23c8f508a52bd8809e2af4290417829b6bb5ae";
> -    sha256 = "1cxxzhm36civ6vjdgrk7mfmlzkih44kdii6l2xgy4r434s8rzcpn";
> -  };
> +stdenv.mkDerivation {
> +  pname = "email-git";

I don't think `-git` is part of the name?

```suggestion
  pname = "email";
```
