From: "vog" <vog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] tw: init at 0-unstable-2026-06-23
Date: Wed, 01 Jul 2026 11:11:06 +0000
Message-ID: <537035.c4853731994@nixpkgs.nixlore.dev>
In-Reply-To: <537035@nixpkgs.nixlore.dev>
References: <537035@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537035#issuecomment-4853731994
X-GitHub-Login: vog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> LGTM. Small question: why is `tw` in `by-name`, since it also contains an OCaml library? If the OCaml library is not intended to be packages, then it might be removed (and the build-inputs not propagated). If it is meant to be packaged, then it rather belongs to `development/ocaml-modules/`: that would be more uniform and more convenient.
> 
> Suggestion: split into multiple outputs (with the `tw` binary in its own `bin` output) and provide a top-level alias `tw = ocamlPackages.tw.bin`.

I was unsure about this, as this is clearly mainly about the CLI tool. But the OCaml library is pretty useful, too, as it allows for constructing tailwind classes in a typesafe way.

I'll follow your suggestion.
