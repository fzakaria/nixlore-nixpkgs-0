From: "ddogfoodd" <ddogfoodd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vmfs-tools: drop
Date: Sun, 07 Jun 2026 08:06:47 +0000
Message-ID: <528671.rc3368986347@nixpkgs.nixlore.dev>
In-Reply-To: <528671.patch.1690513ba891@nixpkgs.nixlore.dev>
References: <528671@nixpkgs.nixlore.dev> <528671.patch.1690513ba891@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528671#discussion_r3368986347
X-GitHub-Login: ddogfoodd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -2249,6 +2249,7 @@ mapAliases {
>    vistafonts-cht = throw "'vistafonts-cht' has been renamed to/replaced by 'vista-fonts-cht'"; # Converted to throw 2025-10-27
>    vkBasalt = throw "'vkBasalt' has been renamed to/replaced by 'vkbasalt'"; # Converted to throw 2025-10-27
>    vkdt-wayland = throw "'vkdt-wayland' has been renamed to/replaced by 'vkdt'"; # Converted to throw 2025-10-27
> +  vmfs-tools = throw "'vmfs-tools' has been removed as it depends on unsupported fuse2 and unmaintained upstream"; # Added 2026-06-06

```suggestion
  vmfs-tools = throw "'vmfs-tools' has been removed as it depends on unsupported fuse2 and is unmaintained upstream"; # Added 2026-06-06
```

nitpick: maybe add "is"?
