From: "mirkolenz" <mirkolenz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] claude-code: default to darwin system certificate bundle
Date: Wed, 28 Oct 2026 06:29:34 +0000
Message-ID: <579756.c6462351252@nixpkgs.nixlore.dev>
In-Reply-To: <579756@nixpkgs.nixlore.dev>
References: <579756@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579756#issuecomment-6462351252
X-GitHub-Login: mirkolenz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For users of nix-darwin that should already give the current cacert: https://github.com/nix-darwin/nix-darwin/blob/bb0b90dbd54e207100de72b5dcbe3188c98a4b69/modules/security/pki/default.nix#L99

AFAIK Apple's own certificates are stored at `/etc/ssl/cert.pem`
