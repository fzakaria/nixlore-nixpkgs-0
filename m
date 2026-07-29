From: "panchoh" <panchoh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emacs.pkgs.ghostel: 0.47 -> 0.48
Date: Wed, 29 Jul 2026 19:00:46 +0000
Message-ID: <547165.c5122280530@nixpkgs.nixlore.dev>
In-Reply-To: <547165@nixpkgs.nixlore.dev>
References: <547165@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547165#issuecomment-5122280530
X-GitHub-Login: panchoh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Some PRs use `emacsPackages.*` and others `emacs.pkgs.*`.

I think the `emacsPackages.*` top level attr is an alias that exists for the purpose of making emacs packages available[^1] on https://search.nixos.org, but the canonical one is `emacs.pkgs.*`.

 @jian-lin, could you shed some light on the distinction, and clarify which one should we use moving forward? I’d rather we all use the same one, for the sake of consistency.
 
 Thank you in advance.
 
[^1]: 9dc126bc2460619d39645c76e59570d31d03b209
