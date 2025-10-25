From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Add maintainer info and descope: init at 1.7.11
Date: Sat, 25 Oct 2025 01:54:28 +0000
Message-ID: <454651.rc2462343197@nixpkgs.nixlore.dev>
In-Reply-To: <454651.patch.6ec6dfd3ddb8@nixpkgs.nixlore.dev>
References: <454651@nixpkgs.nixlore.dev> <454651.patch.6ec6dfd3ddb8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454651#discussion_r2462343197
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/descope/default.nix b/pkgs/development/python-modules/descope/default.nix
> @@ -0,0 +1,54 @@
> [...]
> +
> +  # Package does not include tests in distribution
> +  doCheck = false;
> +
> +  # Skip runtime dependency check - liccheck is a dev dependency
> +  dontCheckRuntimeDeps = true;
> +
> +  meta = with lib; {

```suggestion
  meta = {
```
