From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kea: 2.6.3 -> 3.0.0
Date: Sun, 27 Jul 2025 17:07:44 +0000
Message-ID: <428872.rc2234062962@nixpkgs.nixlore.dev>
In-Reply-To: <428872.rc2234055510@nixpkgs.nixlore.dev>
References: <428872@nixpkgs.nixlore.dev> <428872.rc2234055510@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428872#discussion_r2234062962
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ke/kea/dont-create-system-paths.patch b/pkgs/by-name/ke/kea/dont-create-system-paths.patch
> @@ -0,0 +1,15 @@
> [...]
> ++++ b/meson.build
> +@@ -1118,10 +1118,6 @@ top_docs = [
> + ]
> + install_data(top_docs, install_dir: DATADIR / 'doc/kea')
> + 
> +-install_emptydir(LOGDIR)
> +-install_emptydir(RUNSTATEDIR)
> +-install_emptydir(SHAREDSTATEDIR)

Easier to manage, less noise in the package. It comes down to preference here.
