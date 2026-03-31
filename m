From: "keenanweaver" <keenanweaver@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fooyin: 0.9.2 -> 0.11.1
Date: Tue, 31 Mar 2026 15:12:30 +0000
Message-ID: <504583.r4038150633@nixpkgs.nixlore.dev>
In-Reply-To: <504583@nixpkgs.nixlore.dev>
References: <504583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504583#pullrequestreview-4038150633
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Looks good. I'd be OK with it being merged as is, but we need to get the plugin back as it's technically a breaking change without it. I think the most nix-y way is to make a custom builder like `mkFooyinPlugin`, but it's probably good enough to make a `fooyin-unwrapped`, a `fooyin-plugin-libvgm` derivation, and `symlinkJoin` in this file. I really don't know to do this properly or if it's the best approach--Peter probably knows more on this. In the meantime, I've compiled it in an Arch distrobox and copied the .so to `~/.local/lib/fooyin/plugins`

Reviewed-by: keenanweaver <keenanweaver@users.noreply.github.com>
