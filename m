From: "tebriel" <tebriel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/forgejo.runner: initialize module
Date: Sun, 17 May 2026 00:04:38 +0000
Message-ID: <496325.c4468587353@nixpkgs.nixlore.dev>
In-Reply-To: <496325@nixpkgs.nixlore.dev>
References: <496325@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496325#issuecomment-4468587353
X-GitHub-Login: tebriel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also note: if you use server.connections (and the hard to discover `token_url`) with the `.credentials` [thank you for including the loadcredential bit made my life easier] you need to put labels in both the `labels` and `settings.runner.labels` otherwise the runner doesn't get access to the docker socket.
