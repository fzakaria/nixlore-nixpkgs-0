From: "shymega" <shymega@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildstream-sbom: init at 1.2
Date: Fri, 25 Sep 2026 17:12:54 +0000
Message-ID: <566633.c5836426605@nixpkgs.nixlore.dev>
In-Reply-To: <566633@nixpkgs.nixlore.dev>
References: <566633@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566633#issuecomment-5836426605
X-GitHub-Login: shymega
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This PR was flagged with `7.unmaintained`. The package's `meta` block (including `maintainers = [ shymega ]`) had already been added in a prior local revision but never pushed, and it had a latent bug: the derivation referenced `lib.*` without declaring `lib` as a function argument, which would have failed at evaluation time. Added the missing `lib` argument, re-formatted with `nix fmt`, and amended + pushed the fix.
