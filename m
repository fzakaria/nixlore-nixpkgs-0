From: "ryota2357" <ryota2357@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] koka: 3.1.2 -> 3.2.2
Date: Sun, 27 Jul 2025 09:18:04 +0000
Message-ID: <428791.c3124255149@nixpkgs.nixlore.dev>
In-Reply-To: <428791@nixpkgs.nixlore.dev>
References: <428791@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428791#issuecomment-3124255149
X-GitHub-Login: ryota2357
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have:

1. Fixed the build failure and upgraded to version 3.2.2　(db203fff5ecbcb528c03770ce0bfde09749df1e3)
2. Migrated to `pkgs/by-name` (e0bac290b98c92037c6fb7737557cf45be72325a)
3. Aligned dependencies with [koka/koka.cabal](https://github.com/koka-lang/koka/blob/v3.2.2/koka.cabal) (0b5647dabd4a17cd03f43dc73143d63c13957cce)

@siraben, @sternenseemann, please review!
