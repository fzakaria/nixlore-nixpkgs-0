From: "sifmelcara" <sifmelcara@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] krita: split unwrapped package, prepare for qt6 build
Date: Sun, 21 Dec 2025 04:56:47 +0000
Message-ID: <471324.c3678455739@nixpkgs.nixlore.dev>
In-Reply-To: <471324@nixpkgs.nixlore.dev>
References: <471324@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471324#issuecomment-3678455739
X-GitHub-Login: sifmelcara
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> You could use `nix-diff` to weed out remaining changes:

Thank you! Done. Now nix-diff shows the only build env difference is the ordering of build inputs, I think that's fine, it was ordered quite randomly, now it's sorted alphabetically, with non-qt deps preceding qt deps
