From: "Prince213" <Prince213@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] dovecot_2_4: 2.4.2 -> 2.4.3
Date: Sat, 28 Mar 2026 02:36:48 +0000
Message-ID: <504136.c4146431743@nixpkgs.nixlore.dev>
In-Reply-To: <504136@nixpkgs.nixlore.dev>
References: <504136@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504136#issuecomment-4146431743
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> `dovecot_pkglibexecdir` should be set to the correct by the `dovecot-config` executable. No idea why it points to dovecot_pigeonhole's libexec instead.

Allegedly it's hardcoded to "fix make distcheck for plugins":

https://github.com/dovecot/pigeonhole/blob/2.4.3/m4/dovecot.m4#L458-L467
