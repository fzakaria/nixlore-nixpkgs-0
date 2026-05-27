From: "ryand56" <ryand56@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: wrangler on aarch64-darwin
Date: Wed, 27 May 2026 21:15:46 +0000
Message-ID: <524440.c4558734008@nixpkgs.nixlore.dev>
In-Reply-To: <524440@nixpkgs.nixlore.dev>
References: <524440@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/524440#issuecomment-4558734008
X-GitHub-Login: ryand56
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Most likely another issue then because one build of another version worked and then failed:
https://hydra.nixos.org/build/328901859
https://hydra.nixos.org/build/329530731

Looks to me like a Node.js bug.
