From: "jmbaur" <jmbaur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] busybox: add patch to fix syslogd local logging
Date: Wed, 01 Apr 2026 13:16:08 +0000
Message-ID: <505527.c4170032061@nixpkgs.nixlore.dev>
In-Reply-To: <505527@nixpkgs.nixlore.dev>
References: <505527@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505527#issuecomment-4170032061
X-GitHub-Login: jmbaur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The linked thread says a similar patch was submitted in 2023. Is this definitely a recent regression?

I only see this behavior on 1.37, not 1.36.1 (currently on release-25.11). If it helps, this same patch is also used by alpine: https://gitlab.alpinelinux.org/alpine/aports/-/blob/master/main/busybox/0031-syslogd-fix-wrong-OPT_locallog-flag-detection.patch
