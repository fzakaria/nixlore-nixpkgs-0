From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cups-kyodialog: replace pypdf3 with pypdf
Date: Mon, 06 Apr 2026 13:07:16 +0000
Message-ID: <506381.c4192409042@nixpkgs.nixlore.dev>
In-Reply-To: <506381@nixpkgs.nixlore.dev>
References: <506381@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506381#issuecomment-4192409042
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Feel free to open another PR for the gui, so that we first patch the vulnerable dep out.

> systemd.tmpfiles.rules = [
>   "L+ /usr/share/kyocera - - - - ${pkgs.cups-kyodialog}/share/kyocera"
> ];

Can't we patch this?
