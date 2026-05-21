From: "rvolosatovs" <rvolosatovs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kitty: 0.46.2 -> 0.47.0
Date: Thu, 21 May 2026 11:18:18 +0000
Message-ID: <522587.c4507665440@nixpkgs.nixlore.dev>
In-Reply-To: <522587@nixpkgs.nixlore.dev>
References: <522587@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522587#issuecomment-4507665440
X-GitHub-Login: rvolosatovs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I guess this is somehow not working well with the sandbox, kitty itself works fine so I consider is better to exclude this test.

agreed:

```
=== RUN   TestMachineId
    api_test.go:13: open /etc/machine-id: no such file or directory
--- FAIL: TestMachineId (0.00s)
FAIL
FAIL	github.com/kovidgoyal/kitty/tools/utils/machine_id	0.009s
```
