From: "bdim404" <bdim404@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wg-ddns: init at 1.3
Date: Sat, 06 Dec 2025 17:48:55 +0000
Message-ID: <463375.rc2595199202@nixpkgs.nixlore.dev>
In-Reply-To: <463375.rc2594487824@nixpkgs.nixlore.dev>
References: <463375@nixpkgs.nixlore.dev> <463375.rc2594487824@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463375#discussion_r2595199202
X-GitHub-Login: bdim404
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wg/wg-ddns/package.nix b/pkgs/by-name/wg/wg-ddns/package.nix
> @@ -0,0 +1,36 @@
> [...]
> +  ];
> +
> +  passthru.updateScript = nix-update-script { };
> +
> +  meta = {
> +    description = "A lightweight tool that provides DDNS dynamic DNS support for WireGuard";
> +    homepage = "https://github.com/fernvenue/wg-ddns";
> +    license = lib.licenses.gpl3Only;

@fernvenue Hi, can you confirm that?
