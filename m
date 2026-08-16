From: "zimward" <zimward@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/polkit: add `packages` option
Date: Sun, 16 Aug 2026 12:34:54 +0000
Message-ID: <481862.rc3791753251@nixpkgs.nixlore.dev>
In-Reply-To: <481862.rc3791742376@nixpkgs.nixlore.dev>
References: <481862@nixpkgs.nixlore.dev> <481862.rc3791742376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481862#discussion_r3791753251
X-GitHub-Login: zimward
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/polkit.nix b/nixos/modules/security/polkit.nix
> @@ -162,16 +184,29 @@ in
>      # The polkit daemon reads action/rule files
>      environment.pathsToLink = [ "/share/polkit-1" ];

eventually being able to get rid of this would certainly be nice, but i have no idea how one would implement warnings for this. i'd tentatively say its probably one of those things to transition to over time and make sure the documentation is explicit about it
