From: "n0099" <n0099@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/phpfpm: `php-fpm` silencing workers' log in stderr with php-fpm config `catch_workers_output = true`
Date: Wed, 04 Nov 2026 11:12:19 +0000
Message-ID: <581292.c6629158706@nixpkgs.nixlore.dev>
In-Reply-To: <581292@nixpkgs.nixlore.dev>
References: <581292@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/581292#issuecomment-6629158706
X-GitHub-Login: n0099
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> most applications seem to handle it properly already as shown in (2).

If you mean php config `error_log = stderr`, it should be `/dev/stderr. And currently there's only 6 NixOS module setting this, less than
> php-fpm config `catch_workers_output = yes` is currently set in 16 NixOS modules:[...]

If you mean change it to `syslog`, then assignments to php-fpm config `catch_workers_output` should be removed as it defaults to `no`.
