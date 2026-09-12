From: "ccicnce113424" <ccicnce113424@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/polkit: add `packages` option
Date: Sat, 12 Sep 2026 15:57:01 +0000
Message-ID: <481862.rc3996748825@nixpkgs.nixlore.dev>
In-Reply-To: <481862.rc3791742376@nixpkgs.nixlore.dev>
References: <481862@nixpkgs.nixlore.dev> <481862.rc3791742376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481862#discussion_r3996748825
X-GitHub-Login: ccicnce113424
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/polkit.nix b/nixos/modules/security/polkit.nix
> @@ -162,16 +184,29 @@ in
>      # The polkit daemon reads action/rule files
>      environment.pathsToLink = [ "/share/polkit-1" ];

You can use `nix-locate` to find packages containing `share/polkit-1` and then migrate the corresponding NixOS modules.
