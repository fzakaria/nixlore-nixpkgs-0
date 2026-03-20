From: "azban" <azban@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/snipe-it: Permission denied: '/run/keys/snipe-it/appkey' when setting up snipe-it
Date: Fri, 20 Mar 2026 23:29:25 +0000
Message-ID: <501276.c4101442928@nixpkgs.nixlore.dev>
In-Reply-To: <501276@nixpkgs.nixlore.dev>
References: <501276@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/501276#issuecomment-4101442928
X-GitHub-Login: azban
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, didn't realize `/run/keys/` was already setup. Did you add `snipeit` to the `keys` group?

I imagine the command you are talking about does the same thing that you are doing manually, and it doesn't look like it gets run automatically by the nixos service.
