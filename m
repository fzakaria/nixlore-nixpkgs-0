From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] llama-swap: init at 156, nixos/llama-swap: init module
Date: Mon, 01 Sep 2025 10:52:37 +0000
Message-ID: <431871.c3241912856@nixpkgs.nixlore.dev>
In-Reply-To: <431871@nixpkgs.nixlore.dev>
References: <431871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431871#issuecomment-3241912856
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@bachp ok, I've updated and added separate UI derivation. I think the way I've done it is pretty clean and readable.
I've confirmed `nix-update` is fine with updating all the hashes.

I tweaked the module docs a bit & added the hardening from `llama-cpp`
I also added a test with opt-in model usage. See main post for details.
The full test works fine with the hardening.

I'm not 100% sure on if the `literalExpression` is accurate when rendered in the docs so I do want to double check that.

---

CC @podium868909 to confirm you're happy to be a maintainer of `llama-swap` before we merge
