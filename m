From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: tzdata: fails to build on or after 2026-11-01
Date: Mon, 02 Nov 2026 03:12:01 +0000
Message-ID: <582038.c6568132167@nixpkgs.nixlore.dev>
In-Reply-To: <582038@nixpkgs.nixlore.dev>
References: <582038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/582038#issuecomment-6568132167
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks, see #582069.

> We can help increase the determinism by doing something like `checkFlags = [ "CHECK_NOW_TIMESTAMP=$$SOURCE_DATE_EPOCH" ];`

This is a little too fragile IMO, I'd rather wait for an upstream fix and just disable the tests for now.
