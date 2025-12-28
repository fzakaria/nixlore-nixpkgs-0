From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/matrix-conduit: should default to rocksdb
Date: Sun, 28 Dec 2025 17:19:22 +0000
Message-ID: <473214.c3694900502@nixpkgs.nixlore.dev>
In-Reply-To: <473214@nixpkgs.nixlore.dev>
References: <473214@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/473214#issuecomment-3694900502
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The standard way to transition stateful defaults is to use `system.stateVersion`.

May also be helpful to warn those who don't explicitly have it set.
