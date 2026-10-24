From: "b2ag" <b2ag@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/clevisLuksAskpass: failed to find systemd-reply-password due to mismatching systemd path
Date: Sat, 24 Oct 2026 20:05:05 +0000
Message-ID: <578259.c6388924103@nixpkgs.nixlore.dev>
In-Reply-To: <578259@nixpkgs.nixlore.dev>
References: <578259@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/578259#issuecomment-6388924103
X-GitHub-Login: b2ag
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Workaround: `boot.initrd.clevisLuksAskpass.package = pkgs.clevis.override { systemd = config.systemd.package; };`
