From: "nadir-ishiguro" <nadir-ishiguro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kopia: enable __structuredAttrs
Date: Sun, 19 Apr 2026 22:58:36 +0000
Message-ID: <511562.c4277017084@nixpkgs.nixlore.dev>
In-Reply-To: <511562@nixpkgs.nixlore.dev>
References: <511562@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511562#issuecomment-4277017084
X-GitHub-Login: nadir-ishiguro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

` strictDeps = true;` is already done in [buildGoModule](https://github.com/NixOS/nixpkgs/blob/0ec24d5041944225e87e9040382190ec20e454ed/pkgs/build-support/go/module.nix#L392)

I've seen   `__structuredAttrs = true;` be added to other derivations recently and see no downside, but am also not knowledgeable enough to make an honest judgment. 

If it builds fine, I don't see any issue adding it. Does it actually help in any way?
