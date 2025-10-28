From: "xeniarose" <xeniarose@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: racket: Wrapping launcher scripts causes incorrect argv[0]
Date: Tue, 28 Oct 2025 18:24:08 +0000
Message-ID: <446536.c3457885844@nixpkgs.nixlore.dev>
In-Reply-To: <446536@nixpkgs.nixlore.dev>
References: <446536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/446536#issuecomment-3457885844
X-GitHub-Login: xeniarose
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> [@xeniarose](https://github.com/xeniarose) can you confirm that [#446925](https://github.com/NixOS/nixpkgs/pull/446925) fixes this issue?

yes, the issue appears to be fixed. i built and ran `raco pkg --help` and it displayed the correct executable name. i also tested that `racket` and `drracket` start up correctly
