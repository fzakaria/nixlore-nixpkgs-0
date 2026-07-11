From: "port22exposed" <port22exposed@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] profile-sync-daemon: 6.50 -> 7.00
Date: Sat, 11 Jul 2026 15:12:02 +0000
Message-ID: <500548.rc3564448071@nixpkgs.nixlore.dev>
In-Reply-To: <500548.patch.6a9fb1fe9bab@nixpkgs.nixlore.dev>
References: <500548@nixpkgs.nixlore.dev> <500548.patch.6a9fb1fe9bab@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500548#discussion_r3564448071
X-GitHub-Login: port22exposed
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pr/profile-sync-daemon/package.nix b/pkgs/by-name/pr/profile-sync-daemon/package.nix
> @@ -3,32 +3,64 @@
>    stdenv,
>    fetchFromGitHub,
>    util-linux,

pedantic but util-linux appears to be unused in the derivation would make sense to remove it as an input
