From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ncdu: remove
Date: Tue, 30 Jun 2026 08:48:56 +0000
Message-ID: <536889.rc3497404579@nixpkgs.nixlore.dev>
In-Reply-To: <536889.patch.9b7d254c3d20@nixpkgs.nixlore.dev>
References: <536889@nixpkgs.nixlore.dev> <536889.patch.9b7d254c3d20@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536889#discussion_r3497404579
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -1565,7 +1565,8 @@ mapAliases {
>    nanoblogger = throw "nanoblogger has been removed as upstream stopped developement in 2013"; # Added 2025-09-10
>    nasc = throw "'nasc' has been removed as it was unmaintained and depends on deprecated webkitgtk_4_0"; # Added 2025-10-09
>    nats-streaming-server = throw "'nats-streaming-server' has been removed as critical bug fixes and security fixes will no longer be performed as of June of 2023"; # Added 2025-10-13
> -  ncdu_2 = throw "'ncdu_2' has been renamed to/replaced by 'ncdu'"; # Converted to throw 2025-10-27
> +  ncdu = throw "'ncdu' has been removed as it is unmaintained upstream"; # Converted to throw 2026-06-29
> +  ncdu_2 = throw "'ncdu_2' has been renamed to/replaced by 'ncdu', which has been removed"; # Converted to throw 2025-10-27

```suggestion
  ncdu_2 = throw "'ncdu_2' has been renamed to 'ncdu' as ncud_1 has been removed"; # Converted to throw 2025-10-27
```
