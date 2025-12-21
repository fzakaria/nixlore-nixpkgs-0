From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nix: fix cygwin build
Date: Sun, 21 Dec 2025 02:58:27 +0000
Message-ID: <467538.c3678390874@nixpkgs.nixlore.dev>
In-Reply-To: <467538@nixpkgs.nixlore.dev>
References: <467538@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467538#issuecomment-3678390874
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This PR now only contains one small change to nix packaging, which is also in https://github.com/NixOS/nix/pull/14844.

It won't build in master until the next (or possibly next-next) staging merge, but it should build in staging after this and the last remaining dependency PR (libidn2) makes it there.
