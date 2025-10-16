From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.farith: init at 0.1
Date: Thu, 16 Oct 2025 20:30:27 +0000
Message-ID: <452704.rc2437389354@nixpkgs.nixlore.dev>
In-Reply-To: <452704.patch.c981be7e0c75@nixpkgs.nixlore.dev>
References: <452704@nixpkgs.nixlore.dev> <452704.patch.c981be7e0c75@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452704#discussion_r2437389354
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/farith/default.nix b/pkgs/development/ocaml-modules/farith/default.nix
> @@ -0,0 +1,43 @@
> [...]
> +    domain = "git.frama-c.com";
> +    owner = "pub";
> +    repo = "farith";
> +    tag = version;
> +    hash = "sha256-9TGKeL3DXKEf2RLpkjOTC8aDQeLKSM9QUIiSkFCQW+8=";
> +  };
> +
> +  propogatedBuildInputs = [

```suggestion
  propagatedBuildInputs = [
```
