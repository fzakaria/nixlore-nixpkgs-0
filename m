From: "mana-byte" <mana-byte@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] mistral-vibe: 2.5.0 -> 2.7.2
Date: Mon, 23 Mar 2026 22:20:44 +0000
Message-ID: <502821.rc2977912864@nixpkgs.nixlore.dev>
In-Reply-To: <502821.patch.8e26be719e5a@nixpkgs.nixlore.dev>
References: <502821@nixpkgs.nixlore.dev> <502821.patch.8e26be719e5a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502821#discussion_r2977912864
X-GitHub-Login: mana-byte
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mi/mistral-vibe/package.nix b/pkgs/by-name/mi/mistral-vibe/package.nix

They added new dependencies in [pyproject.toml](https://github.com/mistralai/mistral-vibe/compare/v2.5.0...v2.6.2#diff-50c86b7ed8ac2cf95bd48334961bf0530cdc77b5a56f852c5c61b89d735fd711) not sure if it builds without it.
