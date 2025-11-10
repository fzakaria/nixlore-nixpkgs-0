From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lue: init at 0.3.1
Date: Mon, 10 Nov 2025 00:10:20 +0000
Message-ID: <434726.rc2508424581@nixpkgs.nixlore.dev>
In-Reply-To: <434726.patch.bb2404ae7f4d@nixpkgs.nixlore.dev>
References: <434726@nixpkgs.nixlore.dev> <434726.patch.bb2404ae7f4d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434726#discussion_r2508424581
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/edge-tts/default.nix b/pkgs/development/python-modules/edge-tts/default.nix
> @@ -0,0 +1,58 @@
> [...]
> +  };
> +
> +  build-system = [
> +    setuptools
> +    wheel
> +  ];
> +
> +  propagatedBuildInputs = [

```suggestion
  dependencies = [
```
