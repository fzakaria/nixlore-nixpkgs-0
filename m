From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mayo: init at 0.9.0
Date: Fri, 12 Sep 2025 03:44:24 +0000
Message-ID: <442185.rc2342865494@nixpkgs.nixlore.dev>
In-Reply-To: <442185.patch.d6686eb7c4b7@nixpkgs.nixlore.dev>
References: <442185@nixpkgs.nixlore.dev> <442185.patch.d6686eb7c4b7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442185#discussion_r2342865494
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ma/mayo/package.nix b/pkgs/by-name/ma/mayo/package.nix
> @@ -0,0 +1,54 @@
> [...]
> +    repo = "mayo";
> +    rev = "v${version}";
> +    hash = "sha256-A2ODbbOyoWIhKOWGzSQS2gUF8kpWlN8hN8CdeumAUps=";
> +  };
> +
> +  cmakeFlags = extraCmakeFlags ++ lib.optional withAssimp "-DMayo_BuildPluginAssimp=ON";
> +
> +  buildInputs = [

```suggestion
  strictDeps = true;
  buildInputs = [
```
