From: "arunoruto" <arunoruto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] keyd: add updateScript and do some housekeeping
Date: Wed, 22 Jul 2026 21:32:34 +0000
Message-ID: <544593.c5051812750@nixpkgs.nixlore.dev>
In-Reply-To: <544593@nixpkgs.nixlore.dev>
References: <544593@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544593#issuecomment-5051812750
X-GitHub-Login: arunoruto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Preliminary nit: `appMap` seems like it would be better to put in `passthru` than leaving in the toplevel package attributes.

Makes sense, I moved it to `passthru`.
