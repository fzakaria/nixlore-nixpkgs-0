From: "phanirithvij" <phanirithvij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dprint-plugins: update all plugins
Date: Tue, 21 Oct 2025 11:42:27 +0000
Message-ID: <453928.rc2447839766@nixpkgs.nixlore.dev>
In-Reply-To: <453928.rc2447419091@nixpkgs.nixlore.dev>
References: <453928@nixpkgs.nixlore.dev> <453928.rc2447419091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453928#discussion_r2447839766
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/dp/dprint/plugins/update-plugins.py b/pkgs/by-name/dp/dprint/plugins/update-plugins.py
> @@ -138,7 +138,7 @@ def update_plugins():
>              "updateUrl": update_url,
>              "pname": pname,
>              "version": e["version"],
> -            "description": e["description"],
> +            "description": e["description"].rstrip("."),

Yes, https://github.com/NixOS/nixpkgs/commit/1e377fedf7c63e229b3c86ea46116123b8048332 made it a requirement.
