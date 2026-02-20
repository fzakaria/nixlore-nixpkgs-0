From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/systemd: point various systemd daemons to /etc/static
Date: Fri, 20 Feb 2026 09:34:20 +0000
Message-ID: <491802.r3830981421@nixpkgs.nixlore.dev>
In-Reply-To: <491802@nixpkgs.nixlore.dev>
References: <491802@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491802#pullrequestreview-3830981421
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Thanks for doing this!

It would be nice if more of the nixos config options supported a "null" setting that makes it mutable through systemd APIs (and for them to default to the null setting), but I think it's totally fair to consider those out-of-scope here, with this preventing the patch removal from regressing functionality :)

Reviewed-by: lheckemann <lheckemann@users.noreply.github.com>
