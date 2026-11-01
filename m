From: "yazeed" <yazeed@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] proc-cli: init at 2.4.0
Date: Sun, 01 Nov 2026 22:20:54 +0000
Message-ID: <581248.c6564741890@nixpkgs.nixlore.dev>
In-Reply-To: <581248@nixpkgs.nixlore.dev>
References: <581248@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581248#issuecomment-6564741890
X-GitHub-Login: yazeed
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@evanwporter update: 2.2.0 is out with FreeBSD and NetBSD support, and this PR now builds it (`proc-cli: init at 2.2.0`), with `platforms = linux ++ darwin ++ freebsd ++ netbsd`. The macOS `/etc/passwd` skip is gone too, since 2.2.0 asks the directory service instead. Would you mind rerunning the review when you get a chance?
