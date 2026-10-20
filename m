From: "linusemr618" <linusemr618@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] proton-drive-cli: init at 0.9.0
Date: Tue, 20 Oct 2026 23:46:38 +0000
Message-ID: <557198.c6304363647@nixpkgs.nixlore.dev>
In-Reply-To: <557198@nixpkgs.nixlore.dev>
References: <557198@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557198#issuecomment-6304363647
X-GitHub-Login: linusemr618
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks everyone for the reviews! There is some news regarding the `update.sh`:

I found a way to get rid of the entire script by just using `nix-update-script` and evaluating `JS_VERSION` during build time from `client/js/CHANGELOG.md` instead of hardcoding it.

None of the hashes have changed. Tested on x86_64-linux, including a full update from 0.8.0 via `maintainers/scripts/update.nix`.
