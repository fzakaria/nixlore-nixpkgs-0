From: "nekowinston" <nekowinston@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gnome-remote-desktop: Not functioning
Date: Sat, 07 Mar 2026 16:00:43 +0000
Message-ID: <490350.c4016773127@nixpkgs.nixlore.dev>
In-Reply-To: <490350@nixpkgs.nixlore.dev>
References: <490350@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/490350#issuecomment-4016773127
X-GitHub-Login: nekowinston
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@theCapypara did you see https://github.com/NixOS/nixpkgs/issues/361163#issuecomment-2567342119 ? Starting the services via SSH/terminal emulator with `systemctl start gnome-remote-desktop.service` was what did the trick for me.
