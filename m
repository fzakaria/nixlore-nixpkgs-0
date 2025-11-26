From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] {grafana,yarn-berry_{3,4}-fetcher}: Fix cross
Date: Wed, 26 Nov 2025 00:01:59 +0000
Message-ID: <465092.rc2562025648@nixpkgs.nixlore.dev>
In-Reply-To: <465092.patch.388709dd5984@nixpkgs.nixlore.dev>
References: <465092@nixpkgs.nixlore.dev> <465092.patch.388709dd5984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465092#discussion_r2562025648
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ya/yarn-berry/fetcher/default.nix b/pkgs/by-name/ya/yarn-berry/fetcher/default.nix

TODO: The ` // (callPackage ./fetcher { yarn-berry = finalAttrs; });` should be dropped from `yarn-berry/package.nix`
