From: "OulipianSummer" <OulipianSummer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/drupal: config extend
Date: Fri, 25 Jul 2025 17:01:21 +0000
Message-ID: <428153.c3119501732@nixpkgs.nixlore.dev>
In-Reply-To: <428153@nixpkgs.nixlore.dev>
References: <428153@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428153#issuecomment-3119501732
X-GitHub-Login: OulipianSummer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@NixOS/nix-formatting I'm working on this PR and I can't seem to get the formatting and linting tests to pass.

I've run the following commands on my local, all within the root of nixpkgs, with the latest code from the `master` branch.
 - `nix fmt`
 - `nix-shell --run treefmt`
 - `nix-shell -p nixfmt-tree && treefmt`

None of them have yielded any changes to the files I'm working on, which seems to indicate the formatting is correct. I've even rebased my commit a few times to make sure that wasn't the culprit.

When using `nix-shell`, it looks like the version of `treefmt` that comes with `nixfmt-tree` is `v2.3.1`
I am running this using `nix` version ` 2.28.4`.

The failures (at least according to the job logs) don't appear to be related to this package.

Any clue why this job keeps failing?
