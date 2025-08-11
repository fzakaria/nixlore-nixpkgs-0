From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sasl-xoauth2: init at 0.27
Date: Mon, 11 Aug 2025 14:50:53 +0000
Message-ID: <432579.rc2267027055@nixpkgs.nixlore.dev>
In-Reply-To: <432579.patch.4bf1d7340cda@nixpkgs.nixlore.dev>
References: <432579@nixpkgs.nixlore.dev> <432579.patch.4bf1d7340cda@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432579#discussion_r2267027055
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sa/sasl-xoauth2/package.nix b/pkgs/by-name/sa/sasl-xoauth2/package.nix
> @@ -0,0 +1,67 @@
> [...]
> +  cmake,
> +  curl,
> +  cyrus_sasl,
> +  jsoncpp,
> +  pandoc,
> +  pkg-config,
> +  python3,
> +}:

```suggestion
  makeWrapper,
  nix-update-script,
}:
```
