From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.jack-client: init at 0.5.5
Date: Wed, 24 Jun 2026 09:03:18 +0000
Message-ID: <533115.rc3465854118@nixpkgs.nixlore.dev>
In-Reply-To: <533115.patch.78cde7e5e28f@nixpkgs.nixlore.dev>
References: <533115@nixpkgs.nixlore.dev> <533115.patch.78cde7e5e28f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533115#discussion_r3465854118
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/jack-client/default.nix b/pkgs/development/python-modules/jack-client/default.nix
> @@ -0,0 +1,103 @@
> [...]
> +    substituteInPlace src/jack.py \
> +      --replace-fail "_find_library('libjack64')" "'$LIBJACK2'" \
> +      --replace-fail "_find_library('libjack')" "'$LIBJACK2'" \
> +      --replace-fail "_find_library('jack')" "'$LIBJACK2'"
> +  '';
> +
> +  pythonImportsCheck = [
> +    # Will also ensure LIBJACK2 value is correct.

```suggestion
```
