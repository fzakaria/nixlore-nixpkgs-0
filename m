From: "p-h" <p-h@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] neovim/wrapper: move python3Env and rubyEnv from derivation attrs to passthru
Date: Fri, 13 Nov 2026 13:24:22 +0000
Message-ID: <532737.c6854230921@nixpkgs.nixlore.dev>
In-Reply-To: <532737@nixpkgs.nixlore.dev>
References: <532737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532737#issuecomment-6854230921
X-GitHub-Login: p-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I added the environments to passthru.

While I'm here, I don't understand why the `with*` inputs are part of the output derivation. I you're going to override them, you're going to use `override` and not `overrideAttrs`.
