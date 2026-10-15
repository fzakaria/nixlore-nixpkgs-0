From: "brancengregory" <brancengregory@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rv: init at 0.23.1
Date: Thu, 15 Oct 2026 21:14:38 +0000
Message-ID: <573525.c6202420545@nixpkgs.nixlore.dev>
In-Reply-To: <573525@nixpkgs.nixlore.dev>
References: <573525@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573525#issuecomment-6202420545
X-GitHub-Login: brancengregory
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Kupac Push back if my logic is bad, I don't have many folks to think through these things with! That is actually one of the issues: it is up to me (and soon a person in training) to maintain the nix side of our projects and infrastructure. So far I've been hesitant to have analysts work with our flake file.

I've ran into less issues adding a one off sys dep for an rv-sourced package than I have with building R packages from private repos. I've also run into more cache misses with nix built R packages. Perhaps this is a skill issue though, I'm still only a year in to working with nix.
