From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gamma-launcher: init at 2.5
Date: Sun, 03 Aug 2025 03:08:06 +0000
Message-ID: <430510.rc2249501925@nixpkgs.nixlore.dev>
In-Reply-To: <430510.patch.d24a50147c89@nixpkgs.nixlore.dev>
References: <430510@nixpkgs.nixlore.dev> <430510.patch.d24a50147c89@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430510#discussion_r2249501925
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/python-unrar/default.nix b/pkgs/development/python-modules/python-unrar/default.nix
> @@ -0,0 +1,41 @@
> [...]
> +    pytest
> +
> +    runHook postCheck
> +  '';
> +
> +  meta = with lib; {
> +    homepage = "http://github.com/matiasb/python-unrar";
> +    description = "A ctypes wrapper for UnRAR library, plus a rarfile module on top of it";

```suggestion
    homepage = "http://github.com/matiasb/python-unrar";
    changelog = "https://github.com/matiasb/python-unrar/releases/tag/v${version}"
    description = "A ctypes wrapper for UnRAR library, plus a rarfile module on top of it";
```
