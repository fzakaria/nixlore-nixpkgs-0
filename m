From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/test-driver: add `shell_interact()` support for nspawn containers
Date: Wed, 24 Jun 2026 21:55:26 +0000
Message-ID: <512771.r4566268723@nixpkgs.nixlore.dev>
In-Reply-To: <512771@nixpkgs.nixlore.dev>
References: <512771@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512771#pullrequestreview-4566268723
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

I'm not sure either why you'd need this?

I think having the API existing and not working then is already a footgun, despite a warning in the manual.

Especially `shell_interact` seems particularly boring given the SSH backdoor to me.
