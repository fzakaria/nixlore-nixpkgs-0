From: "ThinkChaos" <ThinkChaos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] lanzaboote-{tool,uefi-stub}: init at 1.2.0
Date: Tue, 03 Mar 2026 05:03:49 +0000
Message-ID: <496059.rc2876112435@nixpkgs.nixlore.dev>
In-Reply-To: <496059.rc2875712330@nixpkgs.nixlore.dev>
References: <496059@nixpkgs.nixlore.dev> <496059.rc2875712330@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496059#discussion_r2876112435
X-GitHub-Login: ThinkChaos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/systems/examples.nix b/lib/systems/examples.nix
> @@ -341,15 +341,15 @@ rec {
>    # UEFI
>    #
>  
> -  x86_64-unknown-uefi = {

The lib.systems code represents the names without "unknown" so I think it's more consistent and grep-able to follow suit.  
I don't really mind either way so if you don't find that convincing I can drop the commit.
