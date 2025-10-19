From: "kachick" <kachick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] crystal_1_18: init at 1.18.2
Date: Sun, 19 Oct 2025 06:50:22 +0000
Message-ID: <453209.c3419265971@nixpkgs.nixlore.dev>
In-Reply-To: <453209@nixpkgs.nixlore.dev>
References: <453209@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453209#issuecomment-3419265971
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am not a Crystal package expert, so it might be better to check the correct maintenance policy with @NixOS/crystal-lang.
But, I think adding the new Crystal version and updating current packages' dependencies are two separate tasks.
So, pinning the Crystal version in the failed packages, such as ameba and blahaj, to the current 1_16 or the existing 1_17 sounds like a suitable solution for this PR.

For example:

https://github.com/NixOS/nixpkgs/blob/b7ecb71b42895b7c9113cd8bdf940f6c8ba4a8a0/pkgs/by-name/am/ameba-ls/package.nix#L4-L12
https://github.com/NixOS/nixpkgs/blob/b7ecb71b42895b7c9113cd8bdf940f6c8ba4a8a0/pkgs/by-name/co/coverage-reporter/package.nix#L3-L8
