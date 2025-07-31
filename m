From: "Stunkymonkey" <Stunkymonkey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/homer: fix escape docstring
Date: Thu, 31 Jul 2025 21:23:02 +0000
Message-ID: <429908.c3141374784@nixpkgs.nixlore.dev>
In-Reply-To: <429908@nixpkgs.nixlore.dev>
References: <429908@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429908#issuecomment-3141374784
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I did check this with `services.homer.virtualHost.caddy.enable = true;` But to be honest not with `services.homer.virtualHost.nginx.enable`.

I just thought it would be the same as for `services.dashy.virtualHost.enableNginx`. Thats where i copied it from.
