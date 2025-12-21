From: "Prince213" <Prince213@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildRustPackage: use cargoHash from finalAttrs
Date: Sun, 21 Dec 2025 06:09:03 +0000
Message-ID: <472287.c3678499323@nixpkgs.nixlore.dev>
In-Reply-To: <472287@nixpkgs.nixlore.dev>
References: <472287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472287#issuecomment-3678499323
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Please use `cargoDeps.overrideAttrs` instead. We don't want extra custom overriders.

I think that also works.  But it will be under `hash` instead of `cargoHash`. (a minor issue)

> The problem is, if we reference `cargoHash` _and friends_ from `finalAttrs`, do we want to automatically decide on the way to define `cargoDeps` based on `finalAttrs`?

I don't think I quite understand this.  The definition we have here for `cargoDeps` is just an initial version and user overrides will take precedence right?

> If so, the `cargoDeps` overriding is likely to break when automatic switching happens.

Please elaborate.
