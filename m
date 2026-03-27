From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] coqPackages.verified-extraction: init at 1.0.0
Date: Fri, 27 Mar 2026 06:14:53 +0000
Message-ID: <503111.c4140447676@nixpkgs.nixlore.dev>
In-Reply-To: <503111@nixpkgs.nixlore.dev>
References: <503111@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503111#issuecomment-4140447676
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There is no `mattam82` maintainer in `maintainers/maintainer-list.nix`. This causes eval failures when calculating maintainers. Proposed a possible fix as:
- https://github.com/NixOS/nixpkgs/pull/503961
