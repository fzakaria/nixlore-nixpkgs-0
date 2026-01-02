From: "lenianiva" <lenianiva@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/anubis: challenge for every request
Date: Fri, 02 Jan 2026 05:25:42 +0000
Message-ID: <475724.c3704487202@nixpkgs.nixlore.dev>
In-Reply-To: <475724@nixpkgs.nixlore.dev>
References: <475724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/475724#issuecomment-3704487202
X-GitHub-Login: lenianiva
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is solved. The problem is not because of Anubis. In 1.24 the change to exempt some browsers from verification was removed:

> Removed rules intended to reward actual browsers due to abuse in the wild.

Because my server uses cloudflare, it is necessary to set the environment variable `CUSTOM_REAL_IP_HEADER` to `CF-Connecting-IP`. I did not set this, which caused the issue. Previously it did not manifest due to the exemption.
