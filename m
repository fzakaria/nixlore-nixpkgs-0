From: "anthonyroussel" <anthonyroussel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kwm: drop
Date: Mon, 22 Dec 2025 22:51:18 +0000
Message-ID: <473014.r3606013945@nixpkgs.nixlore.dev>
In-Reply-To: <473014@nixpkgs.nixlore.dev>
References: <473014@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473014#pullrequestreview-3606013945
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

👍 

I think it is a good idea to remove this package from nixpkgs:

* Upstream repository has been removed
* Main development shifted to a new window manager in early 2017 (chunkwm, also unmaintained/removed now)
* The last release (v4.0.5) dates back to 2017 according to the [bobbyzhu/kwm](https://github.com/bobbyzhu/kwm) repository which is the last known good state before upstream removed it.

Reviewed-by: anthonyroussel <anthonyroussel@users.noreply.github.com>
