From: "xworld21" <xworld21@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: texlive*: fails to build with docs
Date: Sun, 29 Mar 2026 19:56:04 +0000
Message-ID: <504525.c4150973546@nixpkgs.nixlore.dev>
In-Reply-To: <504525@nixpkgs.nixlore.dev>
References: <504525@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/504525#issuecomment-4150973546
X-GitHub-Login: xworld21
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Norbert has fixed the server!

> That makes sense. What's the `.withDocs` patch?

As soon as TeX Live 2025 final hits master, I expect we'll merge #497867 which includes the new `.withDocs` attribute, and a top level `texliveFullWithDocs` for the express purpose of caching the doc containers (the only way to fix #367072 without overloading Hydra). When things are ready, `.__overrideTeXConfig` will disappear from the documentation, and I'll probably add deprecation warnings.
