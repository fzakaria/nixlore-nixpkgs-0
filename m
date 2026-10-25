From: "karstx" <karstx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python313Packages.cynthion: fix build on aarch64-darwin
Date: Sun, 25 Oct 2026 19:47:25 +0000
Message-ID: <578501.c6402336272@nixpkgs.nixlore.dev>
In-Reply-To: <578501@nixpkgs.nixlore.dev>
References: <578501@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578501#issuecomment-6402336272
X-GitHub-Login: karstx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The underlying seems to be this: https://github.com/greatscottgadgets/luna/issues/306. I am not sure if it makes sense to remove the constraint, as this affects the actual bitstream.
