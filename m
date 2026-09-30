From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/postfix-tlspol: fix restart/stop with socket activation
Date: Wed, 30 Sep 2026 15:41:39 +0000
Message-ID: <568671.c5914624727@nixpkgs.nixlore.dev>
In-Reply-To: <568671@nixpkgs.nixlore.dev>
References: <568671@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568671#issuecomment-5914624727
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I opted not to because it tests generic systemd socket/service interaction, nothing specific with postfix-tlspol. I don't expect this to regress going forward.
