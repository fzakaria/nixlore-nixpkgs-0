From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] elfutils: 0.194 -> 0.195
Date: Tue, 19 May 2026 20:27:31 +0000
Message-ID: <511320.c4491758458@nixpkgs.nixlore.dev>
In-Reply-To: <511320@nixpkgs.nixlore.dev>
References: <511320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511320#issuecomment-4491758458
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think `fix-aarch64_attributes.patch` was causing conflicts at the time as it was not present in `master` yet. Otherwise I use `git merge-base origin/staging origin/master` or `git merge-base origin/staging origin/staging-next` if I can for `staging` PRs.
