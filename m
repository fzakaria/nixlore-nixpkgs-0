From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] google-fonts: split into individual font packages
Date: Fri, 15 May 2026 20:13:23 +0000
Message-ID: <511127.c4463191083@nixpkgs.nixlore.dev>
In-Reply-To: <511127@nixpkgs.nixlore.dev>
References: <511127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511127#issuecomment-4463191083
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I wonder if it could be kept in by-name by exposing all the (valid) fonts via separate outputs instead?

Maybe. We'd probably lose searchability on [search.nixos.org](https://search.nixos.org/packages) though and I'm not sure there's a precedent for packages with >2k outputs. Intuitively, and looking at `nerd-fonts` as a similar case, I'd say this should rather be a package set, and `pkgs/by-name` currently simply doesn't support package sets.
