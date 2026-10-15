From: "toastal" <toastal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] factor-lang: 0.101 -> 0.102; Switch to pcre2; mark old versions for removal
Date: Thu, 15 Oct 2026 10:10:07 +0000
Message-ID: <573955.rc4281686052@nixpkgs.nixlore.dev>
In-Reply-To: <573955.rc4278647414@nixpkgs.nixlore.dev>
References: <573955@nixpkgs.nixlore.dev> <573955.rc4278647414@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573955#discussion_r4281686052
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/factor-lang/unwrapped.nix b/pkgs/development/compilers/factor-lang/unwrapped.nix

Is there a way to rely on CI passing? Since upstream says `aarch64-*` is supported, personally I would prefer it be open for someone to *try* it & if it breaks, they can send a patch. I mean there was that big build bug with assets a few version ago that was actually a long-standing bug we didn’t find til recently… Is this reasonable route?
