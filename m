From: "n0099" <n0099@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/phpfpm: `php-fpm` silencing workers' log in stderr with php-fpm config `catch_workers_output = true`
Date: Fri, 20 Nov 2026 04:11:58 +0000
Message-ID: <581292.c7030169570@nixpkgs.nixlore.dev>
In-Reply-To: <581292@nixpkgs.nixlore.dev>
References: <581292@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/581292#issuecomment-7030169570
X-GitHub-Login: n0099
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Two related vulnerabilities that fixed in #590475:
- CVE-2026-129291 GHSA-jm4m-qfqx-967m affects php-fpm config `catch_workers_output = yes`
- CVE-2026-129496 GHSA-gr4f-wgx5-jpfv affects php config `error_log = /path/to/file`
