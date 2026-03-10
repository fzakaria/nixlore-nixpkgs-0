From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] systemd: set kexec-path meson option
Date: Tue, 10 Mar 2026 16:50:58 +0000
Message-ID: <498170.c4032938006@nixpkgs.nixlore.dev>
In-Reply-To: <498170@nixpkgs.nixlore.dev>
References: <498170@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498170#issuecomment-4032938006
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Without this the systemd defaults to /usr/bin/kexec which doesn't exist on NixOS and is thus causing systemctl kexec to fail

How come `nixosTests.kexec` (which uses `systemctl kexec`) succeeds?
