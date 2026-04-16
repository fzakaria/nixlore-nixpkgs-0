From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] forgejo-lts: 11.0.12 -> 15.0.0, forgejo: 14.0.4 -> 15.0.0
Date: Thu, 16 Apr 2026 16:15:14 +0000
Message-ID: <510639.rc3094685497@nixpkgs.nixlore.dev>
In-Reply-To: <510639.patch.bc2fc7ecf1c5@nixpkgs.nixlore.dev>
References: <510639@nixpkgs.nixlore.dev> <510639.patch.bc2fc7ecf1c5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510639#discussion_r3094685497
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fo/forgejo/package.nix b/pkgs/by-name/fo/forgejo/package.nix

Why do we carry the same hashes for the same version in two different files now?

Last time we aliased `forgejo` to `forgejo-lts`: #399322 (eea359794eb02b79069c085b201b486409e618b2)
