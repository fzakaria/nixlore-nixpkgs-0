From: "bendlas" <bendlas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/postfix-tlspol: fix restart/stop with socket activation
Date: Wed, 30 Sep 2026 14:55:44 +0000
Message-ID: <568671.r5367984581@nixpkgs.nixlore.dev>
In-Reply-To: <568671@nixpkgs.nixlore.dev>
References: <568671@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568671#pullrequestreview-5367984581
X-GitHub-Login: bendlas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

> Tested with

the way I could reproduce it was with `systemctl restart postfix-tlspol` ..

as in: starting the service through its service unit would delete the socket file. I do seem to remember that starting the service unit through its socket unit preserved the socket, but not sure any more ..

In any case, I agree that this should fix it.

Reviewed-by: bendlas <bendlas@users.noreply.github.com>
