From: "seh" <seh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nushell: 0.111.0 -> 0.112.1
Date: Wed, 15 Apr 2026 20:35:31 +0000
Message-ID: <509448.rc3089207727@nixpkgs.nixlore.dev>
In-Reply-To: <509448.patch.26c921630420@nixpkgs.nixlore.dev>
References: <509448@nixpkgs.nixlore.dev> <509448.patch.26c921630420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509448#discussion_r3089207727
X-GitHub-Login: seh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/nu/nushell/package.nix b/pkgs/by-name/nu/nushell/package.nix

Per [my comment](https://github.com/NixOS/nixpkgs/pull/486297/changes#r3089188802) in #486297, I think we may need another entry here: `shell::environment::env::env_shlvl_in_exec_repl`.
