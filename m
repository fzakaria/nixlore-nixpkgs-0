From: "rossnomann" <rossnomann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: swift
Date: Tue, 14 Jul 2026 18:12:28 +0000
Message-ID: <540320.c4972475952@nixpkgs.nixlore.dev>
In-Reply-To: <540320@nixpkgs.nixlore.dev>
References: <540320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/540320#issuecomment-4972475952
X-GitHub-Login: rossnomann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This came to me as a dependency of deadbeef. 

Is it possible to set `useSwift = false` by default for swift-corelibs-libdispatch in the deadbeef [buildInputs](https://github.com/NixOS/nixpkgs/blob/18b9261cb3294b6d2a06d03f96872827b8fe2698/pkgs/by-name/de/deadbeef/package.nix#L80)? 

As I can see deadbeef uses libdispatch only and does not require to bring the whole swift package.
