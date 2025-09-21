From: "redianthus" <redianthus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mdbook-plugins: init at 0.2.3
Date: Sun, 21 Sep 2025 20:12:26 +0000
Message-ID: <443828.c3316236676@nixpkgs.nixlore.dev>
In-Reply-To: <443828@nixpkgs.nixlore.dev>
References: <443828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443828#issuecomment-3316236676
X-GitHub-Login: redianthus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I found:

```nix
  cargoBuildFlags = [ "--bin" "mdbook-tabs" ];
  cargoInstallFlags = [ "--bin" "mdbook-tabs" ];
```

Which seems to work as `result/bin` now only contains `mdbook-tabs`. The `mdbook-trunk` executable is not here anymore.

But as I'm not familiar to Rust or Nix enough, I'm not sure if this is the right way to do it.
