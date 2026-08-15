From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nextcloud-notify_push: 1.3.5 -> 1.4.0
Date: Sat, 15 Aug 2026 10:10:01 +0000
Message-ID: <552014.c5301754317@nixpkgs.nixlore.dev>
In-Reply-To: <552014@nixpkgs.nixlore.dev>
References: <552014@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552014#issuecomment-5301754317
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I assume you are not using the module and the declarative app installation method which is required to keep them in sync https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/services/web-apps/nextcloud-notify_push.nix#L183-L185

Unfortunately this is the only way to keep them in sync and all other ways are unsupported.
