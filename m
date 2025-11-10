From: "mima-hlavacek" <mima-hlavacek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cups-brother-dcpt720dw: init at 3.5.0-1
Date: Mon, 10 Nov 2025 10:18:06 +0000
Message-ID: <460141.rc2509751723@nixpkgs.nixlore.dev>
In-Reply-To: <460141.rc2508311470@nixpkgs.nixlore.dev>
References: <460141@nixpkgs.nixlore.dev> <460141.rc2508311470@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460141#discussion_r2509751723
X-GitHub-Login: mima-hlavacek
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

Thanks for the extremely quick review! Applied your suggestions and added myself as a maintainer.
