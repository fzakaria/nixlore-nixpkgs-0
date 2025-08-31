From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/prosody: add muc_notifications module support
Date: Sun, 31 Aug 2025 18:40:30 +0000
Message-ID: <434574.rc2312582717@nixpkgs.nixlore.dev>
In-Reply-To: <434574@nixpkgs.nixlore.dev>
References: <434574@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434574#discussion_r2312582717
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/xmpp/prosody/default.nix b/pkgs/servers/xmpp/prosody/default.nix
> @@ -108,6 +108,7 @@ stdenv.mkDerivation (finalAttrs: {
>  
>    passthru = {
>      communityModules = withCommunityModules;
> +    hasMucNotifications = lib.elem "muc_notifications" withCommunityModules;

Why do we need this? Can't we add this to the withCommunityModules input only?
