From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ohsome-planet: init at 1.1.0
Date: Thu, 14 Aug 2025 06:01:15 +0000
Message-ID: <433363.rc2275568538@nixpkgs.nixlore.dev>
In-Reply-To: <433363.patch.2eb7d7cae355@nixpkgs.nixlore.dev>
References: <433363@nixpkgs.nixlore.dev> <433363.patch.2eb7d7cae355@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433363#discussion_r2275568538
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/oh/ohsome-planet/package.nix b/pkgs/by-name/oh/ohsome-planet/package.nix
> @@ -0,0 +1,57 @@
> [...]
> +    sha256 = null;
> +  };
> +
> +  # FIXME: I didn't realize how to get the sha256 hash for maven
> +  mvnHash = null;
> +
> +  jdk = jdk21;
> +

```suggestion
```

Don't define custom attributes, use `let...in` instead.
