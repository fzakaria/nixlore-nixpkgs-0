From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: chromium,google-chrome,electron: Gets stuck on `Etc/Unknown` (UTC) if `systemd-timedated` sets `/etc/localtime`
Date: Sat, 14 Mar 2026 14:46:57 +0000
Message-ID: <499098.c4060661856@nixpkgs.nixlore.dev>
In-Reply-To: <499098@nixpkgs.nixlore.dev>
References: <499098@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/499098#issuecomment-4060661856
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What is the output of `readlink -m /etc/localtime`? Also, what is the output of `echo $TZ`?
