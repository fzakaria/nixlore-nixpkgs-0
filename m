From: "snue" <snue@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] virtualbox: 7.1.12 -> 7.2.0
Date: Thu, 04 Sep 2025 06:54:01 +0000
Message-ID: <435491.c3252188294@nixpkgs.nixlore.dev>
In-Reply-To: <435491@nixpkgs.nixlore.dev>
References: <435491@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435491#issuecomment-3252188294
X-GitHub-Login: snue
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Same error, probably the package nix file needs some tweaking to use the linked release

Yes, the `kvmPatchVersion` (and hash) in the `virtualbox/default.nix` file needs to be bumped to use the correct KVM patch.
