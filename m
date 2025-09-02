From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gcc: build with --enable-default-pie configure option
Date: Tue, 02 Sep 2025 18:55:40 +0000
Message-ID: <439314.c3246450287@nixpkgs.nixlore.dev>
In-Reply-To: <439314@nixpkgs.nixlore.dev>
References: <439314@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439314#issuecomment-3246450287
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's an interesting question we've not really encountered before. I guess the whole "hardening flags" mechanism was built around just that - hardening "flags" that had to be added to the invocation. It's not really a "flag" anymore if it's built-in. It would actually take a bit of refactoring of `add-hardening.sh` to be able to handle an option that adds flags when it's **dis**abled.

I don't think I have a strong opinion, my only concern being how this might affect more obscure architectures/platforms/stdenvs.
