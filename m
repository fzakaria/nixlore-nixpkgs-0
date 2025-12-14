From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/dovecot: remove option for unit name introspection
Date: Sun, 14 Dec 2025 13:46:03 +0000
Message-ID: <470461.rc2617122934@nixpkgs.nixlore.dev>
In-Reply-To: <470461.patch.e323a8264448@nixpkgs.nixlore.dev>
References: <470461@nixpkgs.nixlore.dev> <470461.patch.e323a8264448@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470461#discussion_r2617122934
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/mail/dovecot.nix b/nixos/modules/services/mail/dovecot.nix
> @@ -295,20 +295,6 @@ in
>  
>      enableLmtp = mkEnableOption "starting the LMTP listener (when Dovecot is enabled)";
>  
> -    hasNewUnitName = mkOption {

Please add `mkRemovedOptionModule` above
