From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/vaultwarden: Allow multiple environment files
Date: Wed, 01 Oct 2025 12:36:13 +0000
Message-ID: <446345.c3356106681@nixpkgs.nixlore.dev>
In-Reply-To: <446345@nixpkgs.nixlore.dev>
References: <446345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446345#issuecomment-3356106681
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Turns out `either path (listOf path)` does not allow `null` anymore, so it's `nullOr (either path (listOf path))`.

No need for `null` as you can make `[ ]` the default.
