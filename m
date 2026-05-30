From: "nmatavka" <nmatavka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hermes-wireshare: a gnutella/torrent servent and edonkey client in java - version 7.0
Date: Sat, 30 May 2026 08:30:09 +0000
Message-ID: <525871.c4582276084@nixpkgs.nixlore.dev>
In-Reply-To: <525871@nixpkgs.nixlore.dev>
References: <525871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525871#issuecomment-4582276084
X-GitHub-Login: nmatavka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@zowoq I'm lost, then. I've made sure it doesn't fetch undeclared dependencies, no ./gradlew --no-daemon shortcuts, calling the standard hooks (runHook pre... and runHook post...). I've done all I could to ensure that it passes review. I don't want this to read as criticism (no, really—I don't), but I'd hoped that after actually developing something useful, it would be less of an uphill struggle to get it actually distributed as a package (or, in the Nix case, as a flake—I'm actually predominantly Nix+Haiku+MacOS)
