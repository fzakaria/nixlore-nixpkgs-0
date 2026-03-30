From: "ilya-fedin" <ilya-fedin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kotatogram-desktop: restore tg_owt patches for older version
Date: Mon, 30 Mar 2026 07:38:11 +0000
Message-ID: <504847.c4152913693@nixpkgs.nixlore.dev>
In-Reply-To: <504847@nixpkgs.nixlore.dev>
References: <504847@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504847#issuecomment-4152913693
X-GitHub-Login: ilya-fedin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> then it's actually strange, why the change to `tg_owt` in `telegram-desktop` affected this package

Maybe there were other abseil/glibc updates during that time?

> By the way this should build now. The problematic was the abseil patch, which seems to be unnecessary now either, I suspect because of the newer version of abseil in nixpkgs-unstable.

Oh, thanks, I thought it was the cstring one.
