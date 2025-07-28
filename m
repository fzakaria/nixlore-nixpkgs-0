From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] elixir-ls: force local installation
Date: Mon, 28 Jul 2025 13:19:34 +0000
Message-ID: <427805.c3127213262@nixpkgs.nixlore.dev>
In-Reply-To: <427805@nixpkgs.nixlore.dev>
References: <427805@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427805#issuecomment-3127213262
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's possible and likely that the vscode extension is not using our patched installer, so it's not using this package at all and instead is running the released installer which does not have the necessary patch to work with the nixpkgs change to deterministic builds. I'd need to see the logs to be sure. Perhaps you can force the vscode extension to use the elixir-ls from the environment, but I'm not a vscode user so I unfortunately can't guide you in that.

I'll ping upstream to see if they can cut a release with the patch.
