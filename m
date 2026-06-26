From: "mrdev023" <mrdev023@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/vaultwarden: Add dataDir options
Date: Fri, 26 Jun 2026 11:46:23 +0000
Message-ID: <529250.rc3481159951@nixpkgs.nixlore.dev>
In-Reply-To: <529250.rc3468967709@nixpkgs.nixlore.dev>
References: <529250@nixpkgs.nixlore.dev> <529250.rc3468967709@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529250#discussion_r3481159951
X-GitHub-Login: mrdev023
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/vaultwarden/default.nix b/nixos/modules/services/security/vaultwarden/default.nix
> @@ -305,8 +315,7 @@ in
>            RestrictNamespaces = true;
>            RestrictRealtime = true;
>            RestrictSUIDSGID = true;
> -          inherit StateDirectory;

Maybe but it's a very restrictive way. For me, i need to mount another disk and i want use it only for some applications not for all services. It's for that, i add this option like on any other services like forgejo and nextcloud for example. If i mount /var/lib on my "data" disk, all services store the data on /var/lib so my data disk it's used to store everything and i don't want that. Because, it's not very relevant to store everything. If you have any other idea how to do that, i'm open to discuss about that. Maybe a better approach or systemd options
