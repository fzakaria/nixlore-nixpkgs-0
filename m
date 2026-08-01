From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zulu26: init at 26.32.13
Date: Sat, 01 Aug 2026 17:07:04 +0000
Message-ID: <548123.c5152470112@nixpkgs.nixlore.dev>
In-Reply-To: <548123@nixpkgs.nixlore.dev>
References: <548123@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548123#issuecomment-5152470112
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

CI is telling me to enable structuredAttrs and strictDeps for the new `zulu26` attribute, which I did (e.g. `nix eval -f . zulu26.__structuredAttrs` returns `true`), but weirdly the path it suggests is all-package.nix.

CI run: https://github.com/NixOS/nixpkgs/actions/runs/30709250891/job/91393718761?pr=548123

cc @NixOS/nixpkgs-vet

Edit: this was on the commit 5b795730b4e6b7637116e2ecdaca3ffa2259918b (previous commit in this PR, force pushed away)
