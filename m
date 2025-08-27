From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] aic8800: init at 1.0.7
Date: Wed, 27 Aug 2025 09:06:34 +0000
Message-ID: <437452.rc2303342266@nixpkgs.nixlore.dev>
In-Reply-To: <437452.r3158971492@nixpkgs.nixlore.dev>
References: <437452@nixpkgs.nixlore.dev> <437452.r3158971492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437452#discussion_r2303342266
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ai/aic8800/package.nix b/pkgs/by-name/ai/aic8800/package.nix
> @@ -0,0 +1,122 @@
> [...]
> +    })
> +    # From: darkprof83 <darkprof83@gmail.com>
> +    # Date: 2025-07-02 16:07:27.081211751 +0500
> +    # Subject: [PATCH 4/4] Add Archer TX1U nano
> +    (fetchpatch {
> +      name = "add-archer-tx1u-nano.patch";
> +      url = "https://raw.githubusercontent.com/darkprof83/aic8800-dkms/refs/heads/master/0005-Add-Archer-TX1U-nano.patch";
> +      sha256 = "sha256-elf5QqMG0UITyLvht2pRDHwQ8l+0q5CbtN8HPQaN25s=";

```suggestion
      hash = "sha256-elf5QqMG0UITyLvht2pRDHwQ8l+0q5CbtN8HPQaN25s=";
```
The `sha256` [hash attribute](https://wiki.nixos.org/wiki/Nix_Hash) in fixed-output derivations has been replaced by the new `hash` attribute, which encourages the use of [SRI hashes](https://www.w3.org/TR/SRI/).
