From: "tebriel" <tebriel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] forgejo-runner: 11.3.1 -> 12.2.0
Date: Sun, 07 Dec 2025 16:37:04 +0000
Message-ID: <468244.c3622487228@nixpkgs.nixlore.dev>
In-Reply-To: <468244@nixpkgs.nixlore.dev>
References: <468244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468244#issuecomment-3622487228
X-GitHub-Login: tebriel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > I don't think forgejo-runner supports aarch64 based on https://code.forgejo.org/forgejo/runner#architectures-os and that there's no aarch64 binaries on the release page.
> 
> Interesting, I've successfully build it on my Macbook M4 via a Linux VM. Just the forgejo NixOS test seems broken.

oh! maybe we should file an issue with the failing test(s) on the upstream repo to see if it's expected? (not required just a thought). If it builds and you've validated it works on aarch we can also conditionally disable the tests on that arch. Thoughts?
