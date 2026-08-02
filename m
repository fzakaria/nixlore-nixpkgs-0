From: "ejiektpobehuk" <ejiektpobehuk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mark: 16.6.0 -> 16.8.9
Date: Sun, 02 Aug 2026 12:45:26 +0000
Message-ID: <547161.rc3699050906@nixpkgs.nixlore.dev>
In-Reply-To: <547161.rc3695181438@nixpkgs.nixlore.dev>
References: <547161@nixpkgs.nixlore.dev> <547161.rc3695181438@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547161#discussion_r3699050906
X-GitHub-Login: ejiektpobehuk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ma/mark/package.nix b/pkgs/by-name/ma/mark/package.nix
> @@ -1,42 +1,62 @@
> [...]
>    buildGoModule,
>    fetchFromGitHub,
> +  iana-etc,
> +  libredirect,
>  }:
>  
>  # Tests with go 1.24 do not work. For now
>  # https://github.com/kovetskiy/mark/pull/581#issuecomment-2797872996

Deleted the commet, force upated the branch, mention you as a co-author
