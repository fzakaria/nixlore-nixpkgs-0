From: "takeda" <takeda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: github-runner: can't run actions that contain hashFiles() function
Date: Sun, 27 Sep 2026 18:07:14 +0000
Message-ID: <566909.c5858407297@nixpkgs.nixlore.dev>
In-Reply-To: <566909@nixpkgs.nixlore.dev>
References: <566909@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/566909#issuecomment-5858407297
X-GitHub-Login: takeda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@SuperSandro2000 no in that ticket github staff (https://github.com/actions/runner/issues/4737#issuecomment-5811627727) specified that this is related to ability for the user to use node20. Github runner still internally requires node20, and that dependency is yet to be removed.
