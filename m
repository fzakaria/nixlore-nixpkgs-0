From: "mirkolenz" <mirkolenz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] claude-code: use nix-shell shebang and npm registry in update script
Date: Sun, 28 Jun 2026 15:20:30 +0000
Message-ID: <536298.c4826532771@nixpkgs.nixlore.dev>
In-Reply-To: <536298@nixpkgs.nixlore.dev>
References: <536298@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536298#issuecomment-4826532771
X-GitHub-Login: mirkolenz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Are you sure `nix shell` isn't compatible with the nixpkgs-update bot? It has already produced multiple update requests in the past. Regarding the version using `$BASE_URL` is more robust in my opinion as it's the same approach the official install script uses and Anthropic is slowly deprecating its npm package anyway.
