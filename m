From: "wishstudio" <wishstudio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] trafficserver10: init at 10.2.1
Date: Sun, 10 May 2026 08:51:34 +0000
Message-ID: <474177.c4414880039@nixpkgs.nixlore.dev>
In-Reply-To: <474177@nixpkgs.nixlore.dev>
References: <474177@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474177#issuecomment-4414880039
X-GitHub-Login: wishstudio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream has already purged PCRE completely: https://github.com/apache/trafficserver/commit/b38147f37095f0bf6f7ebdfb449ea98b1ace0690
But cheking the commit history it seems it will only land in the next major release.
Given we still package `trafficserver-9` which depends on PCRE I feel it is OK to introduce the dependency atm as this is effectively an update rather than a new package. The PCRE dependency will go away in the foreseeable future as the package is actively developed. In the worse case we can bump to master branch later.
