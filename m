From: "dpc" <dpc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] selfci: init at 0-unstable-2026-01-17
Date: Sun, 18 Jan 2026 02:59:45 +0000
Message-ID: <481172.rc2702040969@nixpkgs.nixlore.dev>
In-Reply-To: <481172.patch.971ad07fe763@nixpkgs.nixlore.dev>
References: <481172@nixpkgs.nixlore.dev> <481172.patch.971ad07fe763@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481172#discussion_r2702040969
X-GitHub-Login: dpc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/se/selfci/Cargo.toml.patch b/pkgs/by-name/se/selfci/Cargo.toml.patch
> @@ -0,0 +1,13 @@
> [...]
> +--- a/Cargo.toml
> ++++ b/Cargo.toml
> +@@ -10,7 +10,7 @@ readme = "README.md"
> + keywords = ["ci"]
> + categories = ["development-tools"]
> + authors = ["dpc <dpc@dpc.pw>"]
> +-rust-version = "1.92"
> ++rust-version = "1.91"

Oh. I've just checked the current version of rustc I happened to be using. I can possibly lower this upstream and maybe pin in the flake to keep it easy for everyone.
