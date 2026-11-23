From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/phpfpm: more aggressive hardening
Date: Mon, 23 Nov 2026 23:46:58 +0000
Message-ID: <591856.c7117357344@nixpkgs.nixlore.dev>
In-Reply-To: <591856@nixpkgs.nixlore.dev>
References: <591856@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591856#issuecomment-7117357344
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I assume moodle is failing because of
> NOTICE: PHP message: PHP Warning:  Failed loading Zend extension 'opcache.so' (tried: /nix/store/hc2yb9d5pbd8qd4yrwfshanwnp505038-php-8.3.37/lib/php/extensions/opcache.so (/nix/store/hc2yb9d5pbd8qd4yrwfshanwnp505038-php-8.3.37/lib/php/extensions/opcache.so: cannot open shared object file: No such file or directory), /nix/store/hc2yb9d5pbd8qd4yrwfshanwnp505038-php-8.3.37/lib/php/extensions/opcache.so.so (/nix/store/hc2yb9d5pbd8qd4yrwfshanwnp505038-php-8.3.37/lib/php/extensions/opcache.so.so: cannot open shared object file: No such file or directory)) in Unknown on line 0
