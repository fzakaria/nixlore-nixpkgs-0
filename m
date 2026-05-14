From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] depthcharge-tools: init at 0.6.4
Date: Thu, 14 May 2026 00:55:06 +0000
Message-ID: <518867.rc3238332412@nixpkgs.nixlore.dev>
In-Reply-To: <518867.patch.273396819536@nixpkgs.nixlore.dev>
References: <518867@nixpkgs.nixlore.dev> <518867.patch.273396819536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518867#discussion_r3238332412
X-GitHub-Login: SuperSandro2000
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

Should we instead use makeWrapper or patching of the code instead?
