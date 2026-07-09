From: "jakob1379" <jakob1379@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] codex: 0.142.5 -> 0.144.1
Date: Thu, 09 Jul 2026 19:04:01 +0000
Message-ID: <539632.c4928591884@nixpkgs.nixlore.dev>
In-Reply-To: <539632@nixpkgs.nixlore.dev>
References: <539632@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539632#issuecomment-4928591884
X-GitHub-Login: jakob1379
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

hash is:
```
❯ nurl https://github.com/openai/codex rust-v0.144.0
$ nix flake prefetch --extra-experimental-features 'nix-command flakes' --json github:openai/codex/rust-v0.144.0
fetchFromGitHub {
  owner = "openai";
  repo = "codex";
  tag = "rust-v0.144.0";
  hash = "sha256-GbLeECsju5jifeVah1xN4HFFHxOKtCj55gl/0ZULj+g=";
}
```

and cargohash: `cargoHash = "sha256-S4dsZXfmKvJItL2XYKyxfhqdCMATEG6oPjrtVRwkuYc=";`
