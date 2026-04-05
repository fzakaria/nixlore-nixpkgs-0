From: "yuannan" <yuannan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pince: 0.4.5 -> 0.5
Date: Sun, 05 Apr 2026 15:54:43 +0000
Message-ID: <501635.c4189096190@nixpkgs.nixlore.dev>
In-Reply-To: <501635@nixpkgs.nixlore.dev>
References: <501635@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501635#issuecomment-4189096190
X-GitHub-Login: yuannan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@nbdd0121 can you test my new version please. when I run `sudo pince` it doesn't inherit the envs and my kde theme doesn't pass through, works just fine using `doas pince` or just `pince` which in turn uses pkexec.

We could put the root guard back so that it ensures it uses the sudo from the script which does pass through the PATH.

Alternatively, the guard could just print a warning and let you run it anyway, seems like a good compromise to me.
