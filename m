From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rust-bindgen-unwrapped: use clang from rustc instead of rustPlatform
Date: Fri, 13 Nov 2026 14:17:07 +0000
Message-ID: <586150.c6855540161@nixpkgs.nixlore.dev>
In-Reply-To: <586150@nixpkgs.nixlore.dev>
References: <586150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586150#issuecomment-6855540161
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I also ran into this while debugging bcachefs-tools cross compilation (pulled in when cross-compiling an installer image) in https://github.com/NixOS/nixpkgs/issues/587651.
