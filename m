From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] lanzaboote-{tool,uefi-stub}: init at 1.2.0
Date: Tue, 03 Mar 2026 09:04:31 +0000
Message-ID: <496059.rc2877001967@nixpkgs.nixlore.dev>
In-Reply-To: <496059.rc2875712330@nixpkgs.nixlore.dev>
References: <496059@nixpkgs.nixlore.dev> <496059.rc2875712330@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496059#discussion_r2877001967
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/systems/examples.nix b/lib/systems/examples.nix
> @@ -341,15 +341,15 @@ rec {
>    # UEFI
>    #
>  
> -  x86_64-unknown-uefi = {

I'm more used and would expect that unknown would be used here, so I'd prefer to keep it that way.
