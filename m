From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/zfs: don't prevent a degraded pool machine from booting
Date: Fri, 06 Mar 2026 00:41:12 +0000
Message-ID: <497025.c4008726638@nixpkgs.nixlore.dev>
In-Reply-To: <497025@nixpkgs.nixlore.dev>
References: <497025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497025#issuecomment-4008726638
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Why? It will be in the same state when booted and that can then be observed with zpool status.
