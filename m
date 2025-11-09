From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cups-brother-dcpt720dw: init at 3.5.0-1
Date: Sun, 09 Nov 2025 20:37:02 +0000
Message-ID: <460141.rc2508311470@nixpkgs.nixlore.dev>
In-Reply-To: <460141.patch.96524407a4a1@nixpkgs.nixlore.dev>
References: <460141@nixpkgs.nixlore.dev> <460141.patch.96524407a4a1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460141#discussion_r2508311470
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cu/cups-brother-dcpt720dw/package.nix b/pkgs/by-name/cu/cups-brother-dcpt720dw/package.nix
> @@ -0,0 +1,113 @@
> [...]
> +    platforms = [
> +      "x86_64-linux"
> +      "i686-linux"
> +    ];
> +    downloadPage = "https://support.brother.com/g/b/downloadtop.aspx?c=cn_ot&lang=en&prod=dcpt720dw_cn";
> +    homepage = "http://www.brother.com/";
> +  };
> +}

```suggestion
  meta = {
    description = "Brother DCP-T720DW printer driver";
    license = lib.licenses.unfree;
    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
    maintainers = with lib.maintainers; [ /* TODO: add yourself as a maintainer fist */ ];
    platforms = [
      "x86_64-linux"
      "i686-linux"
    ];
    downloadPage = "https://support.brother.com/g/b/downloadtop.aspx?c=cn_ot&lang=en&prod=dcpt720dw_cn";
    homepage = "http://www.brother.com/";
  };
})
```

Please follow this guide and add yourself as an maintainer:
https://github.com/NixOS/nixpkgs/tree/master/maintainers#how-to-become-a-maintainer
