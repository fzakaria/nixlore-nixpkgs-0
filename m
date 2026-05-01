From: "DESPsyched" <DESPsyched@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] patroni: 4.1.1 -> 4.1.2
Date: Fri, 01 May 2026 06:34:41 +0000
Message-ID: <514792.c4358169700@nixpkgs.nixlore.dev>
In-Reply-To: <514792@nixpkgs.nixlore.dev>
References: <514792@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514792#issuecomment-4358169700
X-GitHub-Login: DESPsyched
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> New optional dep on systemd-python?

Nope, it's been there since v4.1.0 ([commit](https://github.com/patroni/patroni/commit/5ed4d33f7da60a7780a5693c677bcb82249a92f5)), and I had added it to `optional-dependencies` [a while back](https://github.com/NixOS/nixpkgs/commit/cd28ed9229db4fbe3d377f7eeeb8b58b49d83501).
