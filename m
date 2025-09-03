From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jportaudio: init at 0-unstable-2025-10-24
Date: Wed, 03 Sep 2025 04:54:04 +0000
Message-ID: <439674.rc2317756055@nixpkgs.nixlore.dev>
In-Reply-To: <439674.r3178926305@nixpkgs.nixlore.dev>
References: <439674@nixpkgs.nixlore.dev> <439674.r3178926305@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439674#discussion_r2317756055
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/po/portaudio-java/package.nix b/pkgs/by-name/po/portaudio-java/package.nix
> @@ -0,0 +1,98 @@
> [...]
> +      echo "No libjportaudio*.so files found!"
> +      return 1
> +    fi
> +  '';
> +
> +  passthru = {
> +    updateScript = nix-update-script {
> +      attrPath = pname;

```suggestion
```
unnecessary, it won't get this wrong + pname and attrpath not necessarily match
