From: "maevii" <maevii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] convertwithmoss: init at 20.3.0
Date: Fri, 12 Dec 2025 19:20:49 +0000
Message-ID: <470158.rc2615325242@nixpkgs.nixlore.dev>
In-Reply-To: <470158.patch.7dfe637dbbef@nixpkgs.nixlore.dev>
References: <470158@nixpkgs.nixlore.dev> <470158.patch.7dfe637dbbef@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470158#discussion_r2615325242
X-GitHub-Login: maevii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/convertwithmoss/package.nix b/pkgs/by-name/co/convertwithmoss/package.nix
> @@ -0,0 +1,78 @@
> [...]
> +  passthru.updateScript = nix-update-script { };
> +
> +  meta = {
> +    description = "Free multi-sampler converter";
> +    longDescription = ''
> +      Converts multisamples from a source format (WAV, multisample, KMP, wavestate, NKI, SFZ, SoundFont 2) to a different destination format.
> +    '';
> +    homepage = "https://github.com/git-moss/ConvertWithMoss";

```suggestion
    homepage = "https://www.mossgrabers.de/Software/ConvertWithMoss/ConvertWithMoss.html";
```
