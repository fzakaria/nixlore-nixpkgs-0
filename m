From: "witchwildterror" <witchwildterror@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Unable to locate executable 'modprobe'
Date: Thu, 16 Apr 2026 13:38:59 +0000
Message-ID: <504407.c4260493606@nixpkgs.nixlore.dev>
In-Reply-To: <504407@nixpkgs.nixlore.dev>
References: <504407@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/504407#issuecomment-4260493606
X-GitHub-Login: witchwildterror
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@nikstur thank you! but there is still an issue - a few days ago nixos-unstable switched to systemd in initramfs by default (https://github.com/NixOS/nixpkgs/pull/435781) and this error still happens during stage 1. doesn't it need to be fixed there too?
