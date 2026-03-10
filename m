From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] systemd: set kexec-path meson option
Date: Tue, 10 Mar 2026 18:16:43 +0000
Message-ID: <498170.c4033483441@nixpkgs.nixlore.dev>
In-Reply-To: <498170@nixpkgs.nixlore.dev>
References: <498170@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498170#issuecomment-4033483441
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think `systemctl kexec` only calls out to the `kexec` binary if a. kernel hasn't been loaded yet.  The test loads a kernel before calling `systemctl kexec`
