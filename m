From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Portable dependencies?
Date: Fri, 18 Jul 2025 18:06:31 +0000
Message-ID: <425977.c3090264832@nixpkgs.nixlore.dev>
In-Reply-To: <425977@nixpkgs.nixlore.dev>
References: <425977@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/425977#issuecomment-3090264832
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What do you mean, call it via `sh`? Write the shell script wrapper like for tor, make it executable, and update the config to execute the shell wrapper instead of the binary? What is the error?

(What we do, is to package for Nixpkgs, using patchelf to set the dynamic linker and the dependency libraries to be used from Nixpkgs packages, but that's a nix-specific solution, obviously)
