From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] odmpy: init at 0.8.1, python3.pkgs.iso639-lang: init at 2.6.3
Date: Wed, 12 Nov 2025 08:11:25 +0000
Message-ID: <460870.rc2517324537@nixpkgs.nixlore.dev>
In-Reply-To: <460870.patch.e036c2c76ac7@nixpkgs.nixlore.dev>
References: <460870@nixpkgs.nixlore.dev> <460870.patch.e036c2c76ac7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460870#discussion_r2517324537
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/od/odmpy/package.nix b/pkgs/by-name/od/odmpy/package.nix
> @@ -0,0 +1,84 @@
> [...]
> +
> +    runHook postCheck
> +  '';
> +
> +  meta = {
> +    description = "A simple command line manager for OverDrive/Libby loans. Download your library loans from the command line";
> +    homepage = "https://github.com/ping/odmpy";
> +    license = lib.licenses.gpl3Only;

```suggestion
    license = lib.licenses.gpl3Plus;
```
https://github.com/ping/odmpy/blob/40f9be253b7909ad64a176bc160035038ca4db2a/setup.py#L8
