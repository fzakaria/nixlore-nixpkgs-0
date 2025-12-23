From: "ungeskriptet" <ungeskriptet@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib.generators.toINI: allow duplicate sections
Date: Tue, 23 Dec 2025 22:59:19 +0000
Message-ID: <473681.c3688169294@nixpkgs.nixlore.dev>
In-Reply-To: <473681@nixpkgs.nixlore.dev>
References: <473681@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473681#issuecomment-3688169294
X-GitHub-Login: ungeskriptet
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Should this be gated behind an option on the format?
> 
> i.e: `lib.generators.toIni { duplicateSections = true; }`?

There's no need in my opinion, since it doesn't interfere with any other option or break backwards compatibility. The reason why listsAsDuplicateKeys and listToVal for formats.ini exists is because only one option is allowed to be true: https://github.com/NixOS/nixpkgs/blob/master/pkgs/pkgs-lib/formats.nix#L257L262
