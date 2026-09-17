From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Missing Documentation: gitea-actions-runner
Date: Thu, 17 Sep 2026 18:26:13 +0000
Message-ID: <564241.c5719278311@nixpkgs.nixlore.dev>
In-Reply-To: <564241@nixpkgs.nixlore.dev>
References: <564241@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/564241#issuecomment-5719278311
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You are looking for https://search.nixos.org/options?channel=unstable&query=services.forgejo-runner, not `services.gitea-actions-runner`.

We will likely add an eval warning to nudge users of `services.gitea-actions-runner.package = pkgs.forgejo-runner` to the new dedicated `services.forgejo-runner` module before 26.11 branch-off. The module itself provides pretty sophicticated migration instructions.
