From: "kevinmehall" <kevinmehall@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.polars: 1.31.0 -> 1.36.1
Date: Sun, 21 Dec 2025 03:07:49 +0000
Message-ID: <472819.c3678396733@nixpkgs.nixlore.dev>
In-Reply-To: <472819@nixpkgs.nixlore.dev>
References: <472819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472819#issuecomment-3678396733
X-GitHub-Login: kevinmehall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It was using 32-bit indexes before, and that is what they [recommend as a default](https://github.com/pola-rs/polars/tree/py-1.36.1?tab=readme-ov-file#going-big) and what you get with `pip install polars`. Should perhaps be available as an option, though.
