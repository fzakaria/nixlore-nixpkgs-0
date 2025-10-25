From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Add maintainer info and descope: init at 1.7.11
Date: Sat, 25 Oct 2025 01:54:47 +0000
Message-ID: <454651.rc2462343320@nixpkgs.nixlore.dev>
In-Reply-To: <454651.patch.6ec6dfd3ddb8@nixpkgs.nixlore.dev>
References: <454651@nixpkgs.nixlore.dev> <454651.patch.6ec6dfd3ddb8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454651#discussion_r2462343320
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/descope/default.nix b/pkgs/development/python-modules/descope/default.nix
> @@ -0,0 +1,54 @@
> [...]
> +  dontCheckRuntimeDeps = true;
> +
> +  meta = with lib; {
> +    description = "Descope Python SDK";
> +    homepage = "https://descope.com/";
> +    changelog = "https://github.com/descope/python-sdk/releases/tag/${version}";
> +    license = licenses.mit;
> +    maintainers = with maintainers; [ pid1 ];

```suggestion
    maintainers = with lib.maintainers; [ pid1 ];
```
