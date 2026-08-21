From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fetchhg: enable strictDeps, enable structuredAttrs
Date: Fri, 21 Aug 2026 10:38:55 +0000
Message-ID: <552760.c5368780309@nixpkgs.nixlore.dev>
In-Reply-To: <552760@nixpkgs.nixlore.dev>
References: <552760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552760#issuecomment-5368780309
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tested by invalidating the hash, building `nix-build -A rootbar.src` and getting the same hash back.
