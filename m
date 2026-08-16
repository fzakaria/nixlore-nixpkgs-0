From: "ju1m" <ju1m@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/26] bonfire: init at 1.0.7-beta.4
Date: Sun, 16 Aug 2026 22:06:47 +0000
Message-ID: <550073.rc3792933532@nixpkgs.nixlore.dev>
In-Reply-To: <550073.rc3792682283@nixpkgs.nixlore.dev>
References: <550073@nixpkgs.nixlore.dev> <550073.rc3792682283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550073#discussion_r3792933532
X-GitHub-Login: ju1m
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bo/bonfire/extensions/ember/config b/pkgs/by-name/bo/bonfire/extensions/ember/config

unfortunately yes because `deps_nix` generates `appConfigPath = ./config;` in `deps.nix` files, and Nixpkgs' CI (IIRC `nixpkgs-vet`) is not clever enough to know that it's overridden and never actually used.
