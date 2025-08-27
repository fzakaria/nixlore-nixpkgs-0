From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] maintainers: require GitHub handle (enforce via CI)
Date: Wed, 27 Aug 2025 15:31:11 +0000
Message-ID: <437085.rc2304364462@nixpkgs.nixlore.dev>
In-Reply-To: <437085.patch.568b19f65689@nixpkgs.nixlore.dev>
References: <437085@nixpkgs.nixlore.dev> <437085.patch.568b19f65689@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437085#discussion_r2304364462
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/tests/maintainer-module.nix b/lib/tests/maintainer-module.nix
> @@ -17,11 +17,9 @@ in
>      };
>      github = lib.mkOption {
>        type = types.nullOr types.str;

Should the type not also drop `nullOr`? (Same for `githubId`)

```suggestion
      type = types.str;
```
