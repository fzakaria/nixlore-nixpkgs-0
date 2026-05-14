From: "ninelore" <ninelore@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] depthcharge-tools: init at 0.6.4
Date: Thu, 14 May 2026 21:43:37 +0000
Message-ID: <518867.rc3244455786@nixpkgs.nixlore.dev>
In-Reply-To: <518867.rc3238332412@nixpkgs.nixlore.dev>
References: <518867@nixpkgs.nixlore.dev> <518867.rc3238332412@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518867#discussion_r3244455786
X-GitHub-Login: ninelore
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/de/depthcharge-tools/package.nix b/pkgs/by-name/de/depthcharge-tools/package.nix
> @@ -0,0 +1,66 @@
> [...]
> +
> +  dependencies = with python3Packages; [
> +    importlib-resources
> +    importlib-metadata
> +    packaging
> +  ];
> +
> +  propagatedBuildInputs = [

Patching is not an option for me time-wise.
Any major cons of the current way or pros of `makeWrapper`?
