From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/82] swift: 6.3.3 -> 6.4.0
Date: Tue, 20 Oct 2026 02:09:32 +0000
Message-ID: <574002.rc4320774456@nixpkgs.nixlore.dev>
In-Reply-To: <574002.rc4319999148@nixpkgs.nixlore.dev>
References: <574002@nixpkgs.nixlore.dev> <574002.rc4319999148@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574002#discussion_r4320774456
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/swift/by-name/sw/swiftc/package.nix b/pkgs/development/compilers/swift/by-name/sw/swiftc/package.nix

It looks like we should build both on Darwin in that case. I’ll adjust and split things up. Rebuilds are going to take a while to get to testing.
