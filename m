From: "isker" <isker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] amp-cli: fix build on darwin
Date: Sat, 23 May 2026 20:44:16 +0000
Message-ID: <523458.c4526483359@nixpkgs.nixlore.dev>
In-Reply-To: <523458@nixpkgs.nixlore.dev>
References: <523458@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523458#issuecomment-4526483359
X-GitHub-Login: isker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

AI disclosure: Claude diagnosed this problem in my personal config. I wrote the commit, and I verified this manually with nixpkgs-review.

On a related note, I don't understand why things were the way before (beyond that they were copied [from bun](https://github.com/NixOS/nixpkgs/blob/55532ed09e74a950eb4bf1390cdc5e9d4549f2fb/pkgs/by-name/bu/bun/package.nix#L55-L61); why are things that way _there_?). I don't know if postInstall is semantically (in)appropriate for this.
