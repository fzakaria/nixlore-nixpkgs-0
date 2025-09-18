From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] skim: Move shell completions to package
Date: Thu, 18 Sep 2025 17:26:53 +0000
Message-ID: <444067.c3308692848@nixpkgs.nixlore.dev>
In-Reply-To: <444067@nixpkgs.nixlore.dev>
References: <444067@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444067#issuecomment-3308692848
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> not sure how/if shell completions are usually handled by packages themselves

See for example https://github.com/NixOS/nixpkgs/blob/862d555e5ec203661e0c9f4573c92ff78f06affe/pkgs/by-name/se/sequoia-sq/package.nix#L52-L59 (also note the `installShellFiles` in `nativeBuildInputs` further up, this is needed for `installShellCompletion`)
