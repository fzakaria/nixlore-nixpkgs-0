From: "bartoostveen" <bartoostveen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] prometheus-fail2ban-exporter: init at 0.10.3, nixos/prometheus-exporters/fail2ban: init
Date: Wed, 25 Feb 2026 21:46:08 +0000
Message-ID: <494160.c3962287067@nixpkgs.nixlore.dev>
In-Reply-To: <494160@nixpkgs.nixlore.dev>
References: <494160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494160#issuecomment-3962287067
X-GitHub-Login: bartoostveen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also, I am not entirely sure if passing the password file like this
```nix
--web.basic-auth.password="$(cat ${cfg.passwordFile})" \
```
is the right way, but it should be fine for now.
