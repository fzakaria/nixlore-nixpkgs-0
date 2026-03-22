From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: chromium,google-chrome,electron: Gets stuck on `Etc/Unknown` (UTC) if `systemd-timedated` sets `/etc/localtime`
Date: Sun, 22 Mar 2026 23:36:00 +0000
Message-ID: <499098.c4107212080@nixpkgs.nixlore.dev>
In-Reply-To: <499098@nixpkgs.nixlore.dev>
References: <499098@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/499098#issuecomment-4107212080
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm. I assume `timedatectl` shows the time zone as expected?

If so, I suspect this is an upstream issue (something like https://issues.chromium.org/issues/40069710). Could be worth filing a bug report at https://issues.chromium.org/issues/wizard?

(I've enabled services.tzupdate, and I can't reproduce this issue.)
