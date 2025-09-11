From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jiratui: init at 1.1.0
Date: Thu, 11 Sep 2025 12:53:08 +0000
Message-ID: <442025.rc2340712605@nixpkgs.nixlore.dev>
In-Reply-To: <442025@nixpkgs.nixlore.dev>
References: <442025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442025#discussion_r2340712605
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/tonalite/default.nix b/pkgs/development/python-modules/tonalite/default.nix
> @@ -0,0 +1,26 @@
> [...]
> +  pyproject = true;
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    hash = "sha256-KksZMmEF9G3W4BJ8HuluVcSvm7po0AGqzSV94lHg0Ls=";
> +  };
> +
> +  nativeBuildInputs = [

```suggestion
  build-system = [
```
