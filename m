From: "stigtsp" <stigtsp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Update_Request:_gnupg_2.4.8_=E2=86=92_2.5.11?=
Date: Fri, 04 Dec 2026 18:34:42 +0000
Message-ID: <435270.c7420621331@nixpkgs.nixlore.dev>
In-Reply-To: <435270@nixpkgs.nixlore.dev>
References: <435270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/435270#issuecomment-7420621331
X-GitHub-Login: stigtsp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Still early days, but there are indications that the recent situation involves 256-bit elliptic curves:


> Probably the strongest evidence that there exists an expensive break of 256-bit elliptic curves arrived yesterday, [Google announced that root and intermediate CA certificates](https://blog.google/security/keeping-https-connections-safe-in-chrome/) (read: "long-lived") that used the ECDSA P-256 curve would not be accepted after March 17, 2027.

https://sethmlarson.dev/how-to-find-and-upgrade-256-bit-curve-keys


The current plan in nixpkgs for 2.5 is to add `gnupg_25_experimental` when the FreePG 2.5.24 patches arrive:
- https://github.com/NixOS/nixpkgs/pull/515601
