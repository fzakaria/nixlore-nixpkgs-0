From: "bartoostveen" <bartoostveen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/prometheus-exporters/fail2ban: Port is not changed
Date: Sun, 12 Jul 2026 15:20:56 +0000
Message-ID: <541038.c4951700781@nixpkgs.nixlore.dev>
In-Reply-To: <541038@nixpkgs.nixlore.dev>
References: <541038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/541038#issuecomment-4951700781
X-GitHub-Login: bartoostveen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Interesting edge-case. I will make sure to use the pattern other fail2ban exporters [such as the mysqld one](https://github.com/NixOS/nixpkgs/blob/922beff01ebd3959098f6bb4315a6835dd874a0f/nixos/modules/services/monitoring/prometheus/exporters/mysqld.nix#L61) use. PRing a fix in a sec... 😅
