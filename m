From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gamma-launcher: init at 2.5
Date: Sun, 03 Aug 2025 03:01:02 +0000
Message-ID: <430510.rc2249500676@nixpkgs.nixlore.dev>
In-Reply-To: <430510.patch.d24a50147c89@nixpkgs.nixlore.dev>
References: <430510@nixpkgs.nixlore.dev> <430510.patch.d24a50147c89@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430510#discussion_r2249500676
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/python-unrar/default.nix b/pkgs/development/python-modules/python-unrar/default.nix
> @@ -0,0 +1,41 @@
> [...]
> +  '';
> +
> +  meta = with lib; {
> +    homepage = "http://github.com/matiasb/python-unrar";
> +    description = "A ctypes wrapper for UnRAR library, plus a rarfile module on top of it";
> +    license = licenses.gpl3;
> +    maintainers = with maintainers; [ DrymarchonShaun ];
> +  };

```suggestion
  meta = {
    homepage = "http://github.com/matiasb/python-unrar";
    description = "A ctypes wrapper for UnRAR library, plus a rarfile module on top of it";
    license = lib.licenses.gpl3;
    maintainers = with lib.maintainers; [ DrymarchonShaun ];
  };
```
