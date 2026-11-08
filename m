From: "dramforever" <dramforever@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] git-pages: 0.9.1 -> 0.10.2
Date: Sun, 08 Nov 2026 17:47:03 +0000
Message-ID: <582216.c6724902165@nixpkgs.nixlore.dev>
In-Reply-To: <582216@nixpkgs.nixlore.dev>
References: <582216@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582216#issuecomment-6724902165
X-GitHub-Login: dramforever
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not in any way urgent, but something of note in the release notes from v0.10.0

> In the future, we are planning to drop Caddy (from the Docker image) in favor of a built-in solution relying on the standard Go ACME client. The existing Caddy-compatible proxy endpoint will not be removed. You can help by testing the built-in ACME client now; you will need the following configuration: [...]

Would this possibly be preferable to defaulting to using Caddy in the service?
