From: "azban" <azban@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/services/misc/soft-serve: service does not have permissions to execute hooks
Date: Sat, 14 Mar 2026 20:51:30 +0000
Message-ID: <498748.c4061366813@nixpkgs.nixlore.dev>
In-Reply-To: <498748@nixpkgs.nixlore.dev>
References: <498748@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/498748#issuecomment-4061366813
X-GitHub-Login: azban
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I see. Thanks for the tip on entering the unit's namespace. This seems like a bug then? Are you seeing the same behavior?


If so, potential solutions:

1. Easiest thing I can think of is create a user/group and use that.
2. I don't know enough about systemd, and this setup, but I wonder if there is another alternative that includes moving the repos or hooks elsewhere.
3. Maybe there are some service config changes that would allow for this.

I'm happy to make the change, just looking for some direction.
