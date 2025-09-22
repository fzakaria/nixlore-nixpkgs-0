From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gitlab-ci-linter: init at 2.4.0
Date: Mon, 22 Sep 2025 14:38:53 +0000
Message-ID: <445230.rc2368759722@nixpkgs.nixlore.dev>
In-Reply-To: <445230.patch.ecbef01cead9@nixpkgs.nixlore.dev>
References: <445230@nixpkgs.nixlore.dev> <445230.patch.ecbef01cead9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445230#discussion_r2368759722
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -4199,6 +4199,13 @@
> [...]
>    };
> +  caniko = {
> +    email = "gpg@rotas.mozmail.com";
> +    github = "caniko";
> +    githubId = 29519599;
> +    name = "Can H. Tartanoglu";
> +    keys = [ { fingerprint = "DF95 1EC0 9B8F 8094 C616  5589 1D63 6EDE 97DC 0280"; } ];
> +  }

ah, found syntax error
```suggestion
  };
```
