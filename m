From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nextcloud-notify_push: 1.3.5 -> 1.4.0
Date: Sun, 16 Aug 2026 01:03:07 +0000
Message-ID: <552014.c5305056516@nixpkgs.nixlore.dev>
In-Reply-To: <552014@nixpkgs.nixlore.dev>
References: <552014@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552014#issuecomment-5305056516
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looking at the nix-apps path in `config.php` (or `override.config.php` for that matter):
```
$ ls -al /nix/store/dgwr77hfwma6y1afnam3aqj2jd5x2qcw-nextcloud-34.0.2-with-apps/nix-apps/notify_push
lrwxrwxrwx 2 root root 75 Jan  1  1970 /nix/store/dgwr77hfwma6y1afnam3aqj2jd5x2qcw-nextcloud-34.0.2-with-apps/nix-apps/notify_push -> /nix/store/jp6xq3wl5jwkg7z7zj8fnffb26wqxd3x-nextcloud-app-notify_push-1.3.5
```
I wonder why that wasn't updated.
