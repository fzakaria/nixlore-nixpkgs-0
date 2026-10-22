From: "Mowerick" <Mowerick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] notion-electron: 2.4.0 -> 2.5.0
Date: Thu, 22 Oct 2026 07:56:04 +0000
Message-ID: <576701.c6335732579@nixpkgs.nixlore.dev>
In-Reply-To: <576701@nixpkgs.nixlore.dev>
References: <576701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576701#issuecomment-6335732579
X-GitHub-Login: Mowerick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Getting the same error as mentioned [here](https://github.com/NixOS/nixpkgs/pull/576659#issuecomment-6307279769)
> 
> Seems this PR broke the electron_44 build [here](https://github.com/NixOS/nixpkgs/pull/576022)

Problem was fixed in https://github.com/NixOS/nixpkgs/pull/576806
Rebased on master and built it with `nix build .#notion-electron` and `nix run nixpkgs#nixpkgs-review -- pr 576701` successfully.
