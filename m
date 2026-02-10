From: "alejo7797" <alejo7797@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] redis: set config group for service user
Date: Tue, 10 Feb 2026 20:38:08 +0000
Message-ID: <484438.rc2790163752@nixpkgs.nixlore.dev>
In-Reply-To: <484438.rc2789750900@nixpkgs.nixlore.dev>
References: <484438@nixpkgs.nixlore.dev> <484438.rc2789750900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484438#discussion_r2790163752
X-GitHub-Login: alejo7797
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/databases/redis.nix b/nixos/modules/services/databases/redis.nix

Actually that's right, this is the behavior of other modules in Nixpkgs needing to create system users/groups --- when they create a user they set the primary group to "`cfg.group`". Ignore my suggestion.
