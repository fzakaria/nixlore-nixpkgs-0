From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tink-tinkey: init at 1.14.1
Date: Mon, 23 Mar 2026 08:04:35 +0000
Message-ID: <502320.rc2973454758@nixpkgs.nixlore.dev>
In-Reply-To: <502320.patch.09ed0ff73ac6@nixpkgs.nixlore.dev>
References: <502320@nixpkgs.nixlore.dev> <502320.patch.09ed0ff73ac6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502320#discussion_r2973454758
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ti/tink-tinkey/package.nix b/pkgs/by-name/ti/tink-tinkey/package.nix
> @@ -0,0 +1,105 @@
> [...]
> +  ++ (lib.mapAttrsToList (name: dep: "--override_repository=${name}=${dep}") bazelDeps);
> +
> +  fetchAttrs = {
> +    hash = "sha256-FHgi5o6YBGb++z71wYX23QouE3ufQWxvzfk8/THJWvA=";
> +  };
> +
> +  postPatch = ''
> +    rm ./.bazelversion

```suggestion
    rm .bazelversion
```
