From: "water-sucks" <water-sucks@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: direnv
Date: Sat, 15 Nov 2025 02:29:44 +0000
Message-ID: <461781.c3535429000@nixpkgs.nixlore.dev>
In-Reply-To: <461781@nixpkgs.nixlore.dev>
References: <461781@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/461781#issuecomment-3535429000
X-GitHub-Login: water-sucks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems that `fish` is broken right now and is causing this failure for `direnv`, since `fish` is a dependency for `direnv`'s `checkPhase`.

Related: #461406
