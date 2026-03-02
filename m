From: "rollf" <rollf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] corretto11: 11.0.29.7.1 -> 11.0.30.7.1
Date: Mon, 02 Mar 2026 07:51:55 +0000
Message-ID: <487228.c3982711638@nixpkgs.nixlore.dev>
In-Reply-To: <487228@nixpkgs.nixlore.dev>
References: <487228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487228#issuecomment-3982711638
X-GitHub-Login: rollf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I wasn't able to find the root cause of the above mentioned issue but found that building with `--with-boot-jdk=...` (like it's done for [openjdk](https://github.com/NixOS/nixpkgs/blob/732ee53923a1dcac630f15d43de7d4b0eec75b59/pkgs/development/compilers/openjdk/generic.nix#L328)) fixes the problem. I'm closing this PR in favor of https://github.com/NixOS/nixpkgs/pull/495733.
