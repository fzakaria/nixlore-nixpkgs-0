From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nix: fix build in Darwin sandbox
Date: Thu, 22 Oct 2026 00:20:36 +0000
Message-ID: <575005.c6329562960@nixpkgs.nixlore.dev>
In-Reply-To: <575005@nixpkgs.nixlore.dev>
References: <575005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575005#issuecomment-6329562960
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I dug a bit deeper. This is a Nix regression. @yorickvP fixed this in NixOS/nix#8240 and it was sadly regressed as part of NixOS/nix#12481 - the `std::filesystem::exists` throws.

I opened https://github.com/NixOS/nix/pull/16660 with a fix.
