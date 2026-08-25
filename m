From: "SandaruKasa" <SandaruKasa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] readline, readline70: enable structuredAttrs, modernize
Date: Tue, 25 Aug 2026 22:39:52 +0000
Message-ID: <551965.rc3858079801@nixpkgs.nixlore.dev>
In-Reply-To: <551965.patch.07dd2ab10d70@nixpkgs.nixlore.dev>
References: <551965@nixpkgs.nixlore.dev> <551965.patch.07dd2ab10d70@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551965#discussion_r3858079801
X-GitHub-Login: SandaruKasa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/readline/7.0.nix b/pkgs/development/libraries/readline/7.0.nix

I wonder if this should live in `passthru` or maybe get inlined
