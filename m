From: "Shawn8901" <Shawn8901@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: portfolio: All Securities list is invisible
Date: Sat, 26 Sep 2026 01:53:29 +0000
Message-ID: <567025.c5842146806@nixpkgs.nixlore.dev>
In-Reply-To: <567025@nixpkgs.nixlore.dev>
References: <567025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/567025#issuecomment-5842146806
X-GitHub-Login: Shawn8901
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can not reproduce on stable nor unstable with my porfolio files, nor with `.portfolio` nor with the old `.xml`.
Started a stable via `nix run github:nixos/nixpkgs/nixos-26.05#portfolio`, unstable from my running system.

As you wrote that it works with a new porfolio, it honestly sounds like an upstream issue to me, and not an packaging issue (we are not even building portfolio from source here).

You might want to start portfolio from console and attach some logs if there is something visible.
