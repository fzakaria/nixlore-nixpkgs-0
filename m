From: "Uzlkav" <Uzlkav@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] smux: init at 0.3.1
Date: Wed, 01 Jul 2026 14:57:15 +0000
Message-ID: <505348.c4856616536@nixpkgs.nixlore.dev>
In-Reply-To: <505348@nixpkgs.nixlore.dev>
References: <505348@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505348#issuecomment-4856616536
X-GitHub-Login: Uzlkav
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Realized that I've swapped `nativeBuildInputs` and `buildInputs` in my original comment
nativeBuild is indeed for build dependencies, buildInputs is for runtime deps.
So what I should have said is that fzf, tmux, and zoxide should be in buildInputs

About strictDeps, I messed up on that as well - it _is_ enabled already, but not because of `__structuredAttrs`, rather, buildRustPackage enables it by default
