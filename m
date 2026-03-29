From: "dwt" <dwt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lix: fix `installCheckPhase` on Darwin
Date: Sun, 29 Mar 2026 13:39:29 +0000
Message-ID: <504519.c4150183028@nixpkgs.nixlore.dev>
In-Reply-To: <504519@nixpkgs.nixlore.dev>
References: <504519@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504519#issuecomment-4150183028
X-GitHub-Login: dwt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Might also be my too slow machine, what fails was an install check that timed out

```
80/80 installcheck - lix:functional2                                             TIMEOUT        300.15s   killed by signal 15 SIGTERM
```

lets see if there is actually anything to do.
