From: "nikstur" <nikstur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Unable to locate executable 'modprobe'
Date: Tue, 21 Apr 2026 16:01:13 +0000
Message-ID: <504407.c4290005619@nixpkgs.nixlore.dev>
In-Reply-To: <504407@nixpkgs.nixlore.dev>
References: <504407@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/504407#issuecomment-4290005619
X-GitHub-Login: nikstur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> [@nikstur](https://github.com/nikstur) thank you! but there is still an issue - a few days ago nixos-unstable switched to systemd in initramfs by default ([#435781](https://github.com/NixOS/nixpkgs/pull/435781)) and this error still happens during stage 1. doesn't it need to be fixed there too?

You're right. I'll provide a fix today.
