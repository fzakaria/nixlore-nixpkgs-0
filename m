From: "judemille" <judemille@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] redis: set config group for service user
Date: Tue, 10 Feb 2026 20:29:35 +0000
Message-ID: <484438.rc2790130954@nixpkgs.nixlore.dev>
In-Reply-To: <484438.rc2789750900@nixpkgs.nixlore.dev>
References: <484438@nixpkgs.nixlore.dev> <484438.rc2789750900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484438#discussion_r2790130954
X-GitHub-Login: judemille
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/databases/redis.nix b/nixos/modules/services/databases/redis.nix

I'm personally of the opinion it's nice to have the user auto-created if it *is* the default, but having handling for non-default groups is needed.
