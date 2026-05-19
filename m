From: "bokicoder" <bokicoder@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] command-not-found: don't require lib.mkForce to set dbPath
Date: Tue, 19 May 2026 08:26:41 +0000
Message-ID: <517324.rc3264761658@nixpkgs.nixlore.dev>
In-Reply-To: <517324.rc3263405874@nixpkgs.nixlore.dev>
References: <517324@nixpkgs.nixlore.dev> <517324.rc3263405874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517324#discussion_r3264761658
X-GitHub-Login: bokicoder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/command-not-found/command-not-found.nix b/nixos/modules/programs/command-not-found/command-not-found.nix

This aligns with nixpkgs conventions; hiding defaults like this feels weird.
