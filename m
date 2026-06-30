From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [Backport release-25.11] Allow meta.problems while preventing internal use of certain kinds
Date: Tue, 30 Jun 2026 12:29:58 +0000
Message-ID: <535860.c4843473509@nixpkgs.nixlore.dev>
In-Reply-To: <535860@nixpkgs.nixlore.dev>
References: <535860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535860#issuecomment-4843473509
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh yeah it's not that well explained there. The release wiki has more info: https://nixos.github.io/release-wiki/EOL-Cleanup.html

In particular, the source of truth for unmaintained channels is here: https://github.com/NixOS/infra/commits/main/channels.nix

You can also see from the commit history that it generally happens about a month after the new release went out :)
