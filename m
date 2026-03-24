From: "alemonmk" <alemonmk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-25.11] opensmtpd-filter-dkimsign: fix libexec path inconsistency
Date: Tue, 24 Mar 2026 20:27:21 +0000
Message-ID: <497807.c4121149336@nixpkgs.nixlore.dev>
In-Reply-To: <497807@nixpkgs.nixlore.dev>
References: <497807@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497807#issuecomment-4121149336
X-GitHub-Login: alemonmk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, it's weird, I just got to update my flake pins and put `procPackages = [ pkgs.opensmtpd-filter.dkimsign ];`, but opensmtpd somehow not giving damns about `OPENSMTPD_PROC_PATH`. ~~Now I remembered why I wanted the diff in `pkgs/opensmtpd`...~~ That wouldn't work anyway.
