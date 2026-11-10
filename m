From: "KAction" <KAction@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgsStatic.rmlint: fix build
Date: Tue, 10 Nov 2026 05:04:51 +0000
Message-ID: <577125.rc4521321414@nixpkgs.nixlore.dev>
In-Reply-To: <577125.rc4517145885@nixpkgs.nixlore.dev>
References: <577125@nixpkgs.nixlore.dev> <577125.rc4517145885@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577125#discussion_r4521321414
X-GitHub-Login: KAction
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/rm/rmlint/package.nix b/pkgs/by-name/rm/rmlint/package.nix
> @@ -14,6 +14,7 @@
>    pkg-config,
>    polkit,
>    python3,

I don't understand. This is `buildInputs`, so it has to include host-flavored dependencies, not build-flavored dependencies. Am I wrong?
