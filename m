From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] forgejo-runner: 11.0.0 -> 11.1.0
Date: Thu, 18 Sep 2025 13:18:38 +0000
Message-ID: <444025.c3307412569@nixpkgs.nixlore.dev>
In-Reply-To: <444025@nixpkgs.nixlore.dev>
References: <444025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444025#issuecomment-3307412569
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 444025 --additional-package forgejo-runner.tests`
Commit: `9c5ad731e7e1044bebb7444bc8ebf73c182d6d45`

---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- forgejo-runner
- forgejo-runner.tests.sqlite3

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- forgejo-runner
- forgejo-runner.tests.sqlite3

---
### `aarch64-darwin`

  :x: 1 package failed to build:

- forgejo-runner

---

Error logs: `aarch64-darwin`

forgejo-runner
<pre>ok  	code.forgejo.org/forgejo/runner/v11/act/common/git	0.255s
time=&quot;2025-09-18T13:14:53Z&quot; level=debug msg=&quot;using authentication for docker pull&quot;
time=&quot;2025-09-18T13:14:53Z&quot; level=info msg=&quot;using DockerAuthConfig authentication for docker pull&quot;
time=&quot;2025-09-18T13:14:53Z&quot; level=debug msg=&quot;--health-* options &amp;{Test:[CMD-SHELL healthz one] Interval:10s Timeout:5s StartPeriod:30s StartInterval:0s Retries:3}&quot;
time=&quot;2025-09-18T13:14:53Z&quot; level=debug msg=&quot;--volume options (except bind) map[somevolume:{}]&quot;
time=&quot;2025-09-18T13:14:53Z&quot; level=debug msg=&quot;--volume options (only bind) [/frob:/nitz]&quot;
time=&quot;2025-09-18T13:14:53Z&quot; level=debug msg=&quot;--tmpfs options map[/tmp:exec,noatime]&quot;
time=&quot;2025-09-18T13:14:53Z&quot; level=debug msg=&quot;--hostname alternatehost&quot;
time=&quot;2025-09-18T13:14:53Z&quot; level=debug msg=&quot;--health-* options &amp;{Test:[NONE] Interval:0s Timeout:0s StartPeriod:0s StartInterval:0s Retries:0}&quot;
--- FAIL: TestMergeJobOptions (0.00s)
    --- FAIL: TestMergeJobOptions/Ignore (0.00s)
        docker_run_test.go:383:
            	Error Trace:	/nix/var/nix/builds/nix-build-forgejo-runner-11.1.0.drv-31404-3749010429/source/act/container/docker_run_test.go:383
            	Error:      	Received unexpected error:
            	            	Cannot process container options: &#x27;--pid=host --device=/dev/sda&#x27;: &#x27;unknown server OS: darwin&#x27;
            	Test:       	TestMergeJobOptions/Ignore
time=&quot;2025-09-18T13:14:53Z&quot; level=debug msg=&quot;Stripping prefix:/nix/var/nix/builds/nix-build-forgejo-runner-11.1.0.drv-31404-3749010429/TestCopyDir4154442253/001/ src:/nix/var/nix/builds/nix-build-forgejo-runner-11.1.0.drv-31404-3749010429/TestCopyDir4154442253/001/path&quot;
FAIL
FAIL	code.forgejo.org/forgejo/runner/v11/act/container	0.353s
FAIL</pre>
