From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] aic8800: init at 1.0.7
Date: Wed, 27 Aug 2025 09:18:06 +0000
Message-ID: <437452.rc2303369976@nixpkgs.nixlore.dev>
In-Reply-To: <437452.r3158971492@nixpkgs.nixlore.dev>
References: <437452@nixpkgs.nixlore.dev> <437452.r3158971492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437452#discussion_r2303369976
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ai/aic8800/package.nix b/pkgs/by-name/ai/aic8800/package.nix
> @@ -0,0 +1,122 @@
> [...]
> +      url = "https://raw.githubusercontent.com/darkprof83/aic8800-dkms/refs/heads/master/0005-Add-Archer-TX1U-nano.patch";
> +      sha256 = "sha256-elf5QqMG0UITyLvht2pRDHwQ8l+0q5CbtN8HPQaN25s=";
> +    })
> +  ];
> +
> +  nativeBuildInputs = [
> +    dos2unix
> +    gcc

```suggestion
```
`gcc` is available in the default `stdenv`. It is not necessary to add it here.
