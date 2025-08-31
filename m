From: "kuznetsss" <kuznetsss@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/prosody: add muc_notifications module support
Date: Sun, 31 Aug 2025 21:44:32 +0000
Message-ID: <434574.rc2312641939@nixpkgs.nixlore.dev>
In-Reply-To: <434574.rc2312582717@nixpkgs.nixlore.dev>
References: <434574@nixpkgs.nixlore.dev> <434574.rc2312582717@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434574#discussion_r2312641939
X-GitHub-Login: kuznetsss
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/xmpp/prosody/default.nix b/pkgs/servers/xmpp/prosody/default.nix
> @@ -108,6 +108,7 @@ stdenv.mkDerivation (finalAttrs: {
>  
>    passthru = {
>      communityModules = withCommunityModules;
> +    hasMucNotifications = lib.elem "muc_notifications" withCommunityModules;

Sorry, you are right. Fixed
