From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] {forgejo,forgejo-lts,forgejo-runner}: Use stdenvNoCC instead of stdenv
Date: Tue, 31 Mar 2026 16:10:26 +0000
Message-ID: <505358.c4163773015@nixpkgs.nixlore.dev>
In-Reply-To: <505358@nixpkgs.nixlore.dev>
References: <505358@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505358#issuecomment-4163773015
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Correct, it does not. If it did, it would cause a rebuild, but this PR has zero rebuilds.
