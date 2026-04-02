From: "4evy" <4evy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] alt-tab-macos: build from source
Date: Thu, 02 Apr 2026 01:46:59 +0000
Message-ID: <505715.rc3025463050@nixpkgs.nixlore.dev>
In-Reply-To: <505715.rc3025400011@nixpkgs.nixlore.dev>
References: <505715@nixpkgs.nixlore.dev> <505715.rc3025400011@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505715#discussion_r3025463050
X-GitHub-Login: 4evy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/al/alt-tab-macos/package.nix b/pkgs/by-name/al/alt-tab-macos/package.nix
> @@ -1,29 +1,304 @@
> [...]
> +  buildSwiftStubFramework =
> +    {
> +      name,
> +      src,
> +      extraFlags ? [ ],
> +    }:
> +    ''
> +      echo "=== Building ${name} (stub) ==="

Oh right I forgot about nixLog, thanks!
