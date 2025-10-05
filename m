From: "dvaerum" <dvaerum@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rustnet: init at 1.2.0
Date: Sun, 05 Oct 2025 14:59:38 +0000
Message-ID: <445289.c3369113989@nixpkgs.nixlore.dev>
In-Reply-To: <445289@nixpkgs.nixlore.dev>
References: <445289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445289#issuecomment-3369113989
X-GitHub-Login: dvaerum
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @dvaerum sgtm to use the proper reproducible build approach. I'm not that familiar with nix and I don't see exactly where it actually fails. Anyway if I can help with something please let me know.

That is completely fair; I am also not the strongest myself. But at this point I am sure that the problem lies with making `libbpf-sys` I sure that it is a question about exposing the correct environment variable. I will need to find some time to understand the build/compile process better for `libbpf-sys`
