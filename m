From: "arjan-s" <arjan-s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/pretix: starts but only shows Bad Request
Date: Wed, 25 Nov 2026 16:15:54 +0000
Message-ID: <593145.c7167736104@nixpkgs.nixlore.dev>
In-Reply-To: <593145@nixpkgs.nixlore.dev>
References: <593145@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/593145#issuecomment-7167736104
X-GitHub-Login: arjan-s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No relevant output, no. This is all:
```
nov 25 09:14:01 server1 systemd[1]: Starting pretix web service...
nov 25 09:14:01 server1 systemd[1]: Started pretix web service.
nov 25 09:14:02 server1 gunicorn[2279]: [2026-11-25 09:14:02 +0100] [2279] [INFO] Starting gunicorn 26.0.0
nov 25 09:14:02 server1 gunicorn[2279]: [2026-11-25 09:14:02 +0100] [2279] [INFO] Listening at: unix:/run/pretix/pretix.sock (2279)
nov 25 09:14:02 server1 gunicorn[2279]: [2026-11-25 09:14:02 +0100] [2279] [INFO] Using worker: sync
nov 25 09:14:02 server1 gunicorn[2304]: [2026-11-25 09:14:02 +0100] [2304] [INFO] Booting worker with pid: 2304
nov 25 09:14:02 server1 gunicorn[2279]: [2026-11-25 09:14:02 +0100] [2279] [INFO] Control socket listening at /var/lib/pretix/.gunicorn/gunicorn.ctl
```
