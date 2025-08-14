From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ohsome-planet: init at 1.1.0
Date: Thu, 14 Aug 2025 06:09:01 +0000
Message-ID: <433363.rc2275579845@nixpkgs.nixlore.dev>
In-Reply-To: <433363.patch.2eb7d7cae355@nixpkgs.nixlore.dev>
References: <433363@nixpkgs.nixlore.dev> <433363.patch.2eb7d7cae355@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433363#discussion_r2275579845
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/oh/ohsome-planet/package.nix b/pkgs/by-name/oh/ohsome-planet/package.nix
> @@ -0,0 +1,57 @@
> [...]
> +    repo = pname;
> +    rev = "${version}";
> +    # FIXME: I didn't realize how to get the sha256 hash for the source
> +    sha256 = null;
> +  };
> +
> +  # FIXME: I didn't realize how to get the sha256 hash for maven
> +  mvnHash = null;

```suggestion
  mvnHash = "sha256-u4DWXz9FJb0KAwa5U7Y4eGplF2lsekpUcHicAWXBJlM=";
```
