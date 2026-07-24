From: "liberodark" <liberodark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] restic: add fuse3
Date: Fri, 24 Jul 2026 14:51:07 +0000
Message-ID: <545238.c5071178419@nixpkgs.nixlore.dev>
In-Reply-To: <545238@nixpkgs.nixlore.dev>
References: <545238@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545238#issuecomment-5071178419
X-GitHub-Login: liberodark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 545238 --additional-package nixosTests.restic`
Commit: `b8629349eb39c597a8fbb9afe9b9b7d46934167e`

---
### `x86_64-linux`

  :x: 1 package failed to build:

- resticprofile

  :white_check_mark: 1 test built:

- nixosTests.restic

  :white_check_mark: 7 packages built:

- backrest
- deja-dup
- prometheus-restic-exporter
- redu
- restic
- restic-browser
- restique

---

resticprofile
<pre>            Process Priority: 12, Group Priority: 12
            IOPriority: class = 3, value = 0

        prority_test.go:29:
            	Error Trace:	/build/source/priority/prority_test.go:29
            	Error:      	&quot;Process ID: 20070, Group ID: 1\nProcess Priority: 12, Group Priority: 12\nIOPriority: class = 3, value = 0\n&quot; does not contain &quot;Process Priority: 0&quot;
            	Test:       	TestStartProcessWithPriority/WithNormalPriority
    --- FAIL: TestStartProcessWithPriority/WithLowerPriority (0.02s)
        prority_test.go:37: cannot set process group priority, restic will run with the default priority: permission denied
        prority_test.go:44: Process ID: 20116, Group ID: 1
            Process Priority: 12, Group Priority: 12
            IOPriority: class = 3, value = 0

        prority_test.go:48:
            	Error Trace:	/build/source/priority/prority_test.go:48
            	Error:      	&quot;Process ID: 20116, Group ID: 1\nProcess Priority: 12, Group Priority: 12\nIOPriority: class = 3, value = 0\n&quot; does not contain &quot;Process Priority: 10&quot;
            	Test:       	TestStartProcessWithPriority/WithLowerPriority
FAIL
FAIL	github.com/creativeprojects/resticprofile/priority	0.207s
FAIL</pre>
