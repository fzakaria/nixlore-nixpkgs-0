From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: systemd: Connection to the local host terminated.
Date: Thu, 26 Feb 2026 21:23:36 +0000
Message-ID: <493934.c3969312780@nixpkgs.nixlore.dev>
In-Reply-To: <493934@nixpkgs.nixlore.dev>
References: <493934@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/493934#issuecomment-3969312780
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Could you check if https://github.com/NixOS/nixpkgs/pull/480686 fixes the issue to shell into nixos containers?

Could also explicitly put `console.enable = true;` in your container config to see if that helps
