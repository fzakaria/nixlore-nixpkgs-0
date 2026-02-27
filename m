From: "matdibu" <matdibu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkl: 0.29.1 -> 0.31.1
Date: Fri, 27 Feb 2026 15:00:21 +0000
Message-ID: <494791.c3973404605@nixpkgs.nixlore.dev>
In-Reply-To: <494791@nixpkgs.nixlore.dev>
References: <494791@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494791#issuecomment-3973404605
X-GitHub-Login: matdibu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was able to use GitHub Actions runners to double check the builds:

- `ubuntu-latest` aka `x86_64-linux`: `f6kbr99jmp3zksn7hyaijr51z1395846-pkl-0.31.0`
- `ubuntu-24.04-arm` aka `aarch64-linux`: failed exactly like it did on my machine
- `macos-latest` aka `aarch64-darwin`: `k3yvgm6j7isbw0n04jvd6ln0kqg45585-pkl-0.31.0`
