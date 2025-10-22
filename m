From: "Luflosi" <Luflosi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] uboot: expose some comments as longDescription
Date: Wed, 22 Oct 2025 17:29:31 +0000
Message-ID: <452516.c3433443473@nixpkgs.nixlore.dev>
In-Reply-To: <452516@nixpkgs.nixlore.dev>
References: <452516@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452516#issuecomment-3433443473
X-GitHub-Login: Luflosi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can you please elaborate? I don't understand what you mean. As far as I can see, `buildUBoot` adds `meta.description = "Boot loader for embedded systems"` everywhere and I'm not overriding that. If I use the nix repl to take a look at `pkgs.ubootRock64v2.meta` for example, I see both `description` and `longDescription`.
