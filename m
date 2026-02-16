From: "numbleroot" <numbleroot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pyrra: init at 0.9.3
Date: Mon, 16 Feb 2026 13:05:21 +0000
Message-ID: <485430.c3908400593@nixpkgs.nixlore.dev>
In-Reply-To: <485430@nixpkgs.nixlore.dev>
References: <485430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485430#issuecomment-3908400593
X-GitHub-Login: numbleroot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you @Scrumplex for the improvement suggestions and the review!

I've adopted almost all your suggestions, removing the need for the `update.sh` script, integrating `nix-update-script` with `--subpackage ui`, and moving building `ui` into a `buildNpmPackage` (thanks for the pointer).

Only the `${ui}` to `$ui` change that you suggested would consistently fail the `ui` build part (somehow not the Go build part...). Thus, I've kept it at `${ui}` now, as you also mentioned that this is a nit.

Would you mind looking over the changes once more?

Note: I've directly included `pyrra` at version `0.9.3` now (instead of at the older `0.9.2`).
