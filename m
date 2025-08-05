From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/console: start vconsole-setup service after local-fs.target
Date: Tue, 05 Aug 2025 14:05:07 +0000
Message-ID: <430883.c3155381101@nixpkgs.nixlore.dev>
In-Reply-To: <430883@nixpkgs.nixlore.dev>
References: <430883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430883#issuecomment-3155381101
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Could you please provide a minimal reproducer of the issue instead?

As far as I understand, the issue is nix store not being available at the time of this service starting.

I am also using bcachefs if that's a factor. CC @ElvishJerricco who might have an idea about it.

Though AFAIK @JaKooLit does not use bcachefs and this still happens to him (unless disabled by masking).
