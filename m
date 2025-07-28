From: "rorosen" <rorosen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/k3s: fix undefined variable error
Date: Mon, 28 Jul 2025 15:12:37 +0000
Message-ID: <425690.rc2236896996@nixpkgs.nixlore.dev>
In-Reply-To: <425690.rc2236521438@nixpkgs.nixlore.dev>
References: <425690@nixpkgs.nixlore.dev> <425690.rc2236521438@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425690#discussion_r2236896996
X-GitHub-Login: rorosen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/cluster/k3s/default.nix b/nixos/modules/services/cluster/k3s/default.nix
> @@ -40,7 +40,7 @@ let
>      with builtins;

Yes, makes sense. I removed all usages of `with builtins`
