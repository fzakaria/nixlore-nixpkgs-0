From: "axodentally" <axodentally@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vscode-extensions.rust-lang.rust-analyzer: 0.3.2593 -> 0.3.2803
Date: Tue, 03 Mar 2026 15:00:25 +0000
Message-ID: <495088.r3882977515@nixpkgs.nixlore.dev>
In-Reply-To: <495088@nixpkgs.nixlore.dev>
References: <495088@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495088#pullrequestreview-3882977515
X-GitHub-Login: axodentally
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

You can also have a look at the last PR that updated this extension: https://github.com/NixOS/nixpkgs/pull/446008

To check if the extension properly builds after making changes locally, you can run `nix build .#vscode-extensions.rust-lang.rust-analyzer`. 

Also, next time please do not tick the box `Ran nixpkgs-review on this PR` if the build failed. In future, you can directly post the result from nixpkgs-review on your own PR by running `nixpkgs-review pr --post-result 495088` in your local nixpkgs repo.
