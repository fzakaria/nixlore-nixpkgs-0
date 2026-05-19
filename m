From: "mio-aotearoa" <mio-aotearoa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gradle mitm: support jars built from source as dependencies
Date: Tue, 19 May 2026 09:35:19 +0000
Message-ID: <521882.c4486418189@nixpkgs.nixlore.dev>
In-Reply-To: <521882@nixpkgs.nixlore.dev>
References: <521882@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/521882#issuecomment-4486418189
X-GitHub-Login: mio-aotearoa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

one possible implementation and a proof of concept: implement a replacement logic in mitm-cache.fetch -> https://github.com/mio-19/repo/blob/3eaa2f92541d951e2f6b875503c85a746163bbf1/flake.nix#L217 https://github.com/mio-19/repo/blob/3eaa2f92541d951e2f6b875503c85a746163bbf1/libs/mitm-cache-fetch/package.nix
