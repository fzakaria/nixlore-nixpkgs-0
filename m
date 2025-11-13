From: "austinbutler" <austinbutler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] playwright: 1.54.0 -> 1.56.1
Date: Thu, 13 Nov 2025 17:58:25 +0000
Message-ID: <460313.c3529033909@nixpkgs.nixlore.dev>
In-Reply-To: <460313@nixpkgs.nixlore.dev>
References: <460313@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460313#issuecomment-3529033909
X-GitHub-Login: austinbutler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For Linux, since that's what I'm on: `nix build .#playwright-driver.browsers`. For macOS it was from adding your branch to the `flake.nix` for a project and running it via CI.

You can see all the updates in my branch: https://github.com/austinbutler/nixpkgs/compare/master...austinbutler:nixpkgs:playwright-155.
