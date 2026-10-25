From: "Berna-L" <Berna-L@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: poetry 2.5.1: test error from unmaintained dependency on Darwin
Date: Sun, 25 Oct 2026 19:12:56 +0000
Message-ID: <578875.c6401963843@nixpkgs.nixlore.dev>
In-Reply-To: <578875@nixpkgs.nixlore.dev>
References: <578875@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/578875#issuecomment-6401963843
X-GitHub-Login: Berna-L
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't know what happened or changed, but tried running `nix shell nixpkgs#poetry`, it built correctly, then uncommented the package in my config and, as expected, it used the locally cached build without issue. Thanks for your attention.
