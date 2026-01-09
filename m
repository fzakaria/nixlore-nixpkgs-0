From: "jpds" <jpds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixosTests.lomiri: Drop named arguments in retry call
Date: Fri, 09 Jan 2026 23:44:36 +0000
Message-ID: <478555.c3731011639@nixpkgs.nixlore.dev>
In-Reply-To: <478555@nixpkgs.nixlore.dev>
References: <478555@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478555#issuecomment-3731011639
X-GitHub-Login: jpds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@OPNA2608 No idea why, but this hanged twice at (whilst passing on the third attempt):

```
machine: (finished: must succeed: sleep 2, in 2.04 seconds)
machine: sending key 'alt-f4'
machine: (finished: sending key 'alt-f4', in 0.01 seconds)
(finished: subtest: system settings open, in 168.86 seconds)
(finished: run the VM test script, in 801.71 seconds)
```
