From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/zfs: fix error when sendmail is not configured and zed is enabled
Date: Sun, 15 Mar 2026 14:14:19 +0000
Message-ID: <472235.c4063076982@nixpkgs.nixlore.dev>
In-Reply-To: <472235@nixpkgs.nixlore.dev>
References: <472235@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472235#issuecomment-4063076982
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I use `ZED_EMAIL_PROG = "${lib.getBin pkgs.mailutils}/bin/mail";` in my config and now I get this assertion failure, while this should not affect me at all, right?
