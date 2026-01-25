From: "raffaelschneider" <raffaelschneider@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hx: init at 0.4.2
Date: Sun, 25 Jan 2026 16:07:36 +0000
Message-ID: <483671.c3796876724@nixpkgs.nixlore.dev>
In-Reply-To: <483671@nixpkgs.nixlore.dev>
References: <483671@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483671#issuecomment-3796876724
X-GitHub-Login: raffaelschneider
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The package structure and formatting are now correct (all CI checks pass).

However, the hashes are still placeholders (`sha256-AAA...`). I don't have nix available locally to compute the correct hashes.

Could a maintainer or reviewer help compute the hashes by running:
```bash
nix-build -A hx
```

The error output will show the correct `hash` for the source, and after updating that, running again will show the correct `cargoHash`.

Alternatively, if someone can point me to an online tool or CI-based method to compute these hashes, I'd be happy to update them myself.
