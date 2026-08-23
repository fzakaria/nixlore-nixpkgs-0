From: "ryand56" <ryand56@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-26.05] balatro: rename conflicting src attribute
Date: Sun, 23 Aug 2026 19:23:18 +0000
Message-ID: <555316.c5388000142@nixpkgs.nixlore.dev>
In-Reply-To: <555316@nixpkgs.nixlore.dev>
References: <555316@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555316#issuecomment-5388000142
X-GitHub-Login: ryand56
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, but the old behavior was causing build failures for me anyways with:
```console
error: The "src" package has been renamed to "simple-revision-control". If you encounter this error and did not intend to use that package you may have a falsely constructed overlay.
```

It's pulling in a conflicting alias for me on stable.
