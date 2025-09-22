From: "UlyssesZh" <UlyssesZh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] irtt: init at 0.9.1
Date: Mon, 22 Sep 2025 01:18:47 +0000
Message-ID: <440150.r3250266259@nixpkgs.nixlore.dev>
In-Reply-To: <440150@nixpkgs.nixlore.dev>
References: <440150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440150#pullrequestreview-3250266259
X-GitHub-Login: UlyssesZh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Diff looks good, but `irtt client --hmac=irttuser irtt.heistp.net` does not seem to work because the server seems to be offline, so I tried running `irtt server` and `irtt client localhost` on the same machine, and it seems to work nicely.

Reviewed-by: UlyssesZh <UlyssesZh@users.noreply.github.com>
