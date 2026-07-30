From: "dschrempf" <dschrempf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: texlivePackages.minted: Cannot build LaTeX pdf
Date: Thu, 30 Jul 2026 17:51:46 +0000
Message-ID: <542483.c5134367754@nixpkgs.nixlore.dev>
In-Reply-To: <542483@nixpkgs.nixlore.dev>
References: <542483@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/542483#issuecomment-5134367754
X-GitHub-Login: dschrempf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Orbion-J This is an overlay that you have to use so you can use `texlive` with `minted`. Depending on your setup, you have to add this overlay at a different place in your NixOS configuration.

https://nixos.org/manual/nixpkgs/unstable/#chap-overlays
