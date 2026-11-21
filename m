From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] dettato: init at 2.0.0
Date: Sat, 21 Nov 2026 21:39:25 +0000
Message-ID: <591270.rc4655122637@nixpkgs.nixlore.dev>
In-Reply-To: <591270.patch.3dec58525765@nixpkgs.nixlore.dev>
References: <591270@nixpkgs.nixlore.dev> <591270.patch.3dec58525765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591270#discussion_r4655122637
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pretty-midi/default.nix b/pkgs/development/python-modules/pretty-midi/default.nix
> @@ -0,0 +1,42 @@
> [...]
> +    pname = "pretty_midi";
> +    inherit version;
> +    hash = "sha256-yR5AybCHsFEfUDw++7qJK0HnBIyDHK/cy/a6llYyoL8=";
> +  };
> +
> +  build-system = [
> +    setuptools
> +    wheel

```suggestion
```
wheel is generally never needed in nixpkgs
