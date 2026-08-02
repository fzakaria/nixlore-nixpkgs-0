From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/snapserver: add dbus config for avahi
Date: Sun, 02 Aug 2026 13:53:29 +0000
Message-ID: <548066.c5158339627@nixpkgs.nixlore.dev>
In-Reply-To: <548066@nixpkgs.nixlore.dev>
References: <548066@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548066#issuecomment-5158339627
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Disabling `DynamicUser` as a supposed "fix" for avahi client creation is wrong. Please properly root-cause the situation and relax the systemd hardening as needed.

I'm opposed to static user/group for snapserver.
