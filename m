From: "phaer" <phaer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pkgs-lib/formats: reimplement toml.generate with Rust
Date: Mon, 27 Apr 2026 08:37:01 +0000
Message-ID: <513796.c4325445414@nixpkgs.nixlore.dev>
In-Reply-To: <513796@nixpkgs.nixlore.dev>
References: <513796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513796#issuecomment-4325445414
X-GitHub-Login: phaer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The closure size jumps from 8.6MiB (go-toml) to 46.9MiB, but it's still significantly smaller than the original remarshal

Did you measure runtime performance as well?
