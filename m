From: "dasj19" <dasj19@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] summon: 0.10.9 -> 0.10.10
Date: Thu, 11 Dec 2025 19:08:40 +0000
Message-ID: <469752.r3568918217@nixpkgs.nixlore.dev>
In-Reply-To: <469752@nixpkgs.nixlore.dev>
References: <469752@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469752#pullrequestreview-3568918217
X-GitHub-Login: dasj19
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

The build succeeds, tried the binary briefly.

I noticed the following:
```
./result/bin/summon --version
summon version unset-unset
```
Both the current and the new version of the program do not report the correct version of the binary. This ought to be looked at in a future PR.

Reviewed-by: dasj19 <dasj19@users.noreply.github.com>
