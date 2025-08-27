From: "kachick" <kachick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lima, lima-additional-guestagents: share source
Date: Wed, 27 Aug 2025 12:31:31 +0000
Message-ID: <437460.c3228019901@nixpkgs.nixlore.dev>
In-Reply-To: <437460@nixpkgs.nixlore.dev>
References: <437460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437460#issuecomment-3228019901
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>not just inherit from the lima package directly?

`lima-additional-guestagents` is a required input of lima package. 

https://github.com/NixOS/nixpkgs/blob/85947bca15b23ceefda386c0e88f4d78fc6559ae/pkgs/by-name/li/lima/package.nix#L13

In my understanding, if inherit the lima package from the lima-additional-guestagents, it makes a circular dependency.
