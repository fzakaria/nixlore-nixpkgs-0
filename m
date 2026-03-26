From: "ccicnce113424" <ccicnce113424@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kmscon: 9.3.2 -> 9.3.3
Date: Thu, 26 Mar 2026 18:48:22 +0000
Message-ID: <503780.rc2997002181@nixpkgs.nixlore.dev>
In-Reply-To: <503780.rc2996976583@nixpkgs.nixlore.dev>
References: <503780@nixpkgs.nixlore.dev> <503780.rc2996976583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503780#discussion_r2997002181
X-GitHub-Login: ccicnce113424
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/km/kmscon/package.nix b/pkgs/by-name/km/kmscon/package.nix

Checked nix-tree—both are transitive dependencies via pango. Since kmscon now supports freetype, it makes sense to include it in buildInputs explicitly.
