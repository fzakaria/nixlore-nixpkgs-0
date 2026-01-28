From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/services.picom: use libconfig to generate the config
Date: Wed, 28 Jan 2026 12:55:29 +0000
Message-ID: <480156.c3811152119@nixpkgs.nixlore.dev>
In-Reply-To: <480156@nixpkgs.nixlore.dev>
References: <480156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480156#issuecomment-3811152119
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What's wrong with the formatter? I think it's just that Nix lists are mapped to libconfig lists `(⋅,⋅)` but some settings like `shadow-exclude` are libconfig arrays `[⋅,⋅]`. So, we only need to mark them with `lib.mkArray`.
