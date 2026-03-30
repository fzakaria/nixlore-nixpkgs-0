From: "abkein" <abkein@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kotatogram-desktop: restore tg_owt patches for older version
Date: Mon, 30 Mar 2026 07:16:01 +0000
Message-ID: <504847.c4152803392@nixpkgs.nixlore.dev>
In-Reply-To: <504847@nixpkgs.nixlore.dev>
References: <504847@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504847#issuecomment-4152803392
X-GitHub-Login: abkein
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Didn't thought about it, but since in `overrideAttrs` list-valued attributes are replaced, then it's actually strange, why the change to `tg_owt` in `telegram-desktop` affected this package.

By the way this should build now. The problematic was the abseil patch, which seems to be unnecessary now either, I suspect because of the newer version of abseil in nixpkgs-unstable.
