From: "taranarmo" <taranarmo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gemini-cli: A system error occurred: uv_os_get_passwd returned ENOENT
Date: Mon, 29 Sep 2025 18:22:08 +0000
Message-ID: <442213.c3348403136@nixpkgs.nixlore.dev>
In-Reply-To: <442213@nixpkgs.nixlore.dev>
References: <442213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/442213#issuecomment-3348403136
X-GitHub-Login: taranarmo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We don't include patches for JS dependencies in the nixpkgs' package therefore can't include this patch (at least I don't know the way to do it). Since the problem happens on Darwin with seatbelt, it may be connected to nix's sandboxing.
