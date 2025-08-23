From: "ArmelClo" <ArmelClo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] phosh: 0.44.1 -> 0.48.0
Date: Sat, 23 Aug 2025 17:52:13 +0000
Message-ID: <433732.c3217223419@nixpkgs.nixlore.dev>
In-Reply-To: <433732@nixpkgs.nixlore.dev>
References: <433732@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433732#issuecomment-3217223419
X-GitHub-Login: ArmelClo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just found out that OfBorg failed with the phosh test.

@donovanglover @zhaofengli 
Do you know why it failed ? [file](https://github.com/NixOS/nixpkgs/blob/ee1fea380d89c0f01f802fed6bb1874c629f1d6c/nixos/tests/phosh.nix).
The error seems to be: 
`gkr-pam: couldn't unlock the login keyring.`

The issue  appeared between release-24.11 and release-25.05.
I assume it because of an update of gnome ?
