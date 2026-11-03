From: "mirdukkkkk" <mirdukkkkk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libcss: fix CVE-2026-116740
Date: Tue, 03 Nov 2026 12:01:05 +0000
Message-ID: <582411.c6603246144@nixpkgs.nixlore.dev>
In-Reply-To: <582411@nixpkgs.nixlore.dev>
References: <582411@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582411#issuecomment-6603246144
X-GitHub-Login: mirdukkkkk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/netsurf-browser/libcss/commit/499f1c4601ad39942fd1b2204053a387bec9b989 fixes a separate NULL pointer dereference in `css__parse_calc_value()` when parsing incomplete `calc()` expressions. It is unrelated to the media query parser issue addressed by this PR.

I’d prefer to keep this PR scoped to CVE-2026-116740 and handle https://github.com/netsurf-browser/libcss/commit/499f1c4601ad39942fd1b2204053a387bec9b989 separately if needed.

I can work on a separate PR as well, if you don’t mind.
