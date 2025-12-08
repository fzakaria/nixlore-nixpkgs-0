From: "nekowinston" <nekowinston@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tree-sitter: fix pkgsStatic build
Date: Mon, 08 Dec 2025 11:01:49 +0000
Message-ID: <443375.c3626345927@nixpkgs.nixlore.dev>
In-Reply-To: <443375@nixpkgs.nixlore.dev>
References: <443375@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443375#issuecomment-3626345927
X-GitHub-Login: nekowinston
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Agreed that we should be using the upstream solution, however that PR still tries to install the .so AND .a files inside `install`, regardless of which make step is specified. (`all` still runs.) https://github.com/tree-sitter/tree-sitter/blob/3182efeccc5de2f50d4611466607222a29a4b059/Makefile#L85-L95

I meant to create a follow-up PR upstream, but I never got around to it.
