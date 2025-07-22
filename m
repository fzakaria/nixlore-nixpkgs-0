From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dropbox: avoid manual assert
Date: Tue, 22 Jul 2025 17:57:41 +0000
Message-ID: <426897.rc2223388610@nixpkgs.nixlore.dev>
In-Reply-To: <426897.rc2217776713@nixpkgs.nixlore.dev>
References: <426897@nixpkgs.nixlore.dev> <426897.rc2217776713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426897#discussion_r2223388610
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/dropbox/default.nix b/pkgs/applications/networking/dropbox/default.nix
> @@ -23,7 +14,7 @@ let
>        x86_64-linux = "217.4.4417";
>        i686-linux = "206.3.6386";
>      }
> -    .${stdenv.hostPlatform.system};
> +    .${stdenv.hostPlatform.system} or "";

Like the other one with Zoom, I sort of hate this, but in no way does that distaste override the mission of enabling asserts everywhere.
