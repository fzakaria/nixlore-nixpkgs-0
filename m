From: "felixsinger" <felixsinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/pgadmin: Apply more hardening settings
Date: Mon, 13 Oct 2025 18:07:31 +0000
Message-ID: <449299.rc2427005558@nixpkgs.nixlore.dev>
In-Reply-To: <449299.rc2426959884@nixpkgs.nixlore.dev>
References: <449299@nixpkgs.nixlore.dev> <449299.rc2426959884@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449299#discussion_r2427005558
X-GitHub-Login: felixsinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/admin/pgadmin.nix b/nixos/modules/services/admin/pgadmin.nix
> @@ -232,17 +234,20 @@ in
>          CapabilityBoundingSet = "";
>          LockPersonality = true;
>          MemoryDenyWriteExecute = true;
> +        MountAPIVFS = true;

That is my final goal, but using a different root directory requires much more work. As I'm saying in the commit message, I'm just adding it as it's enabled anyway and required later.
