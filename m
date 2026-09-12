From: "sandydoo" <sandydoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: cachix on (aarch64-)darwin
Date: Sat, 12 Sep 2026 11:50:53 +0000
Message-ID: <562481.c5645704077@nixpkgs.nixlore.dev>
In-Reply-To: <562481@nixpkgs.nixlore.dev>
References: <562481@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/562481#issuecomment-5645704077
X-GitHub-Login: sandydoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The Nix library does some funky stuff. I thought we'd removed this: https://github.com/NixOS/nix/pull/16067

I'm out touching grass with barely working 3g. cc @domenkozar 

I'd check which version of Nix we're linking against. If it's something else, we'd need to deal with the original issue again.
AFAIU this is a build error when the libnixstore is loaded, so disabling tests wouldn't help.
