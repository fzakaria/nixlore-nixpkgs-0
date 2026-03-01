From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/misc/nixpkgs: add documentation for nixpkgs.config.allowUnfreePackages
Date: Sun, 01 Mar 2026 10:18:10 +0000
Message-ID: <485365.r3871839758@nixpkgs.nixlore.dev>
In-Reply-To: <485365@nixpkgs.nixlore.dev>
References: <485365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485365#pullrequestreview-3871839758
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Nit: I find the structure of this documentation weird, currently it has:
- introduction of `allowUnfreePackages` and `allowUnfreePredicate`
- description of `allowUnfreePackages`
- description of `allowUnfreePredicate`
- example with `allowUnfreePredicate`
- example with `allowUnfreePackages` and `allowUnfreePredicate`
- mention that both can coexist

What about changing the structure to this?:
- introduction of `allowUnfreePackages` and `allowUnfreePredicate`
- description of `allowUnfreePackages`
- example with `allowUnfreePackages`
- description of `allowUnfreePredicate`
- example with `allowUnfreePredicate`
- mention that both can coexist

Overall this documentation looks good, I don't have major suggestions, thanks for working on it!
