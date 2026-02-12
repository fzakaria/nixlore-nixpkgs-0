From: "kajusnau" <kajusnau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xdg-user-dirs: re-enable xdg autostart
Date: Thu, 12 Feb 2026 08:54:33 +0000
Message-ID: <489425.c3889577081@nixpkgs.nixlore.dev>
In-Reply-To: <489425@nixpkgs.nixlore.dev>
References: <489425@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489425#issuecomment-3889577081
X-GitHub-Login: kajusnau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Does adding it to `systemd.packages` solve the issue?

No, it doesn't seem to. The service appears in `/etc/systemd/user/xdg-user-dirs.service` but still is not started automatically.
