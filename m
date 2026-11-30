From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openvpn: enable strictDeps, enable structuredAttrs
Date: Mon, 30 Nov 2026 10:40:54 +0000
Message-ID: <595500.c7275931633@nixpkgs.nixlore.dev>
In-Reply-To: <595500@nixpkgs.nixlore.dev>
References: <595500@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595500#issuecomment-7275931633
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Actually, I had recalled strictDeps when considering
> OpenVPN uses `AC_PATH_PROGS` to locate `systemd-ask-password`

... but the explicitly defined path doesn't seem too ugly, so I haven't tried to improve that.
