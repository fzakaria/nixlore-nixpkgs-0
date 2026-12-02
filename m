From: "nullcubee" <nullcubee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixos/pelican-panel: enable plugin support
Date: Wed, 02 Dec 2026 22:39:01 +0000
Message-ID: <589604.c7360977270@nixpkgs.nixlore.dev>
In-Reply-To: <589604@nixpkgs.nixlore.dev>
References: <589604@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589604#issuecomment-7360977270
X-GitHub-Login: nullcubee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> however that does not allow ye to grant a role admin access (which is what we need) because we want to allow our admins to just sign in with their own accounts and manage the server without needing to login as the root account.
> 
> EDIT: just looked at teh code for it and seems that that might not support groups either....

I'm currently running the Generic OIDC Providers plugin (as testing, it loves to randomly break and spam the logs, but that's our problem) and yeah I don't see any references to groups either in the configuration. The best option I can think of at the moment (which you may have already tried) is to have the root user grant admin access to the admins via roles inside of pelican panel, which would allow the admins to manage that stuff in future. Sub-optimal, but it doesn't require sharing the root account login.
