From: "tbutter" <tbutter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] [26.05] picocrypt-ng: 2.09 -> 2.18
Date: Sat, 05 Sep 2026 20:22:48 +0000
Message-ID: <537218.c5554542137@nixpkgs.nixlore.dev>
In-Reply-To: <537218@nixpkgs.nixlore.dev>
References: <537218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537218#issuecomment-5554542137
X-GitHub-Login: tbutter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> is there any breaking changes to be wary of?

The is one potential breaking change in 2.15:

> Open a 2.15+ volume in a PRE-2.15 build (downgrade): ⚠️ Not guaranteed for non-ASCII passwords. Older builds do not normalize, so they only open such a volume if the password is entered in exactly its NFC form. (ASCII-password volumes remain compatible both ways.)

This only affect non-ascii passwords if you later downgrade to a version < 2.15
