From: "Wulfsta" <Wulfsta@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] amdsmi: expose as python module
Date: Sun, 15 Feb 2026 16:59:37 +0000
Message-ID: <490590.c3904818223@nixpkgs.nixlore.dev>
In-Reply-To: <490590@nixpkgs.nixlore.dev>
References: <490590@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490590#issuecomment-3904818223
X-GitHub-Login: Wulfsta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Makes sense but this isn't quite doing the right thing, `python314Packages.amdsmi` still ends up with `lib/python3.13/...`

Ooops, forgot to override python - I’ll fix it.
