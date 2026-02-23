From: "aionescu" <aionescu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/ntfy: remove redundant user creation
Date: Mon, 23 Feb 2026 20:29:01 +0000
Message-ID: <492803.rc2842930126@nixpkgs.nixlore.dev>
In-Reply-To: <492803.patch.ff089f6c28ba@nixpkgs.nixlore.dev>
References: <492803@nixpkgs.nixlore.dev> <492803.patch.ff089f6c28ba@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492803#discussion_r2842930126
X-GitHub-Login: aionescu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/ntfy-sh.nix b/nixos/modules/services/misc/ntfy-sh.nix

These options are now unneeded, I would suggest removing them as well.
