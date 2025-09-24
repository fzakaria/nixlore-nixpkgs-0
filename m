From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib.ron: init
Date: Wed, 24 Sep 2025 20:57:00 +0000
Message-ID: <440544.r3264684843@nixpkgs.nixlore.dev>
In-Reply-To: <440544@nixpkgs.nixlore.dev>
References: <440544@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440544#pullrequestreview-3264684843
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Preliminary review. I've had a look at the overall design, but very little at the implementation.

## Testing

This is a lot of intricate code, so it needs tests.
You can add them in `lib/tests`.
A basic test strategy would be to use `lib/tests/misc.nix`, but for really good coverage, you could generate pairs of RON and expected parsed Nix values with a Rust program. (rnix, or just go via JSON).

## Documentation

Format lgtm overall, but the new sublibrary needs to be added in `doc/doc-support/lib-function-docs.nix`.
Not sure if we have something for an introductory section to lay out the in-Nix format, but I guess `toRON` could just refer to `fromRON` to achieve something similar.
