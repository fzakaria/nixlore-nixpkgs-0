From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/37] nixos/test-driver: add support for nspawn containers
Date: Sat, 28 Feb 2026 17:57:44 +0000
Message-ID: <478109.rc2867715510@nixpkgs.nixlore.dev>
In-Reply-To: <478109.rc2867530576@nixpkgs.nixlore.dev>
References: <478109@nixpkgs.nixlore.dev> <478109.rc2867530576@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478109#discussion_r2867715510
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/nspawn-container/default.nix b/nixos/modules/virtualisation/nspawn-container/default.nix
> @@ -71,6 +71,14 @@ in
>      boot.isNspawnContainer = true;
>  
>      assertions = [
> +      {
> +        assertion = config.specialisation == { };

Ahh thanks for reminding me what it was btw, I actually didn't remember anymore :D
