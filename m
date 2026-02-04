From: "martinetd" <martinetd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libbpf: 1.6.2 -> 1.6.3
Date: Wed, 04 Feb 2026 12:52:04 +0000
Message-ID: <486871.c3847272712@nixpkgs.nixlore.dev>
In-Reply-To: <486871@nixpkgs.nixlore.dev>
References: <486871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486871#issuecomment-3847272712
X-GitHub-Login: martinetd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Whole libbpf.tests passed for me. (this picked atop nixpkgs master, on x86_64-linux)

Given the content of the update (adding a couple of `const` keywords to please gcc), I don't expect any regression here -- thanks for merging!
