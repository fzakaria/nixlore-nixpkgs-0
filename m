From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] osmium: init at 0.0.16
Date: Sat, 14 Mar 2026 00:35:39 +0000
Message-ID: <497201.rc2934350083@nixpkgs.nixlore.dev>
In-Reply-To: <497201.patch.e746eabfd16d@nixpkgs.nixlore.dev>
References: <497201@nixpkgs.nixlore.dev> <497201.patch.e746eabfd16d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497201#discussion_r2934350083
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/os/osmium/package.nix b/pkgs/by-name/os/osmium/package.nix
> @@ -0,0 +1,129 @@
> [...]
> +      "InstantMessaging"
> +    ];
> +    mimeTypes = [ "x-scheme-handler/osmium" ];
> +    startupWMClass = "Osmium";
> +  };
> +
> +  meta = {
> +    description = "A globally distributed community messaging and voice/video platform.";

```suggestion
    description = "Globally distributed community messaging and voice/video platform";
```
