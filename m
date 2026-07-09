From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] forgejo: 15.0.3 -> 15.0.4
Date: Thu, 09 Jul 2026 18:11:45 +0000
Message-ID: <539984.c4928168429@nixpkgs.nixlore.dev>
In-Reply-To: <539984@nixpkgs.nixlore.dev>
References: <539984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539984#issuecomment-4928168429
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

x86 works fine for me, but I can't get a clean build of forgejo on aarch64.

```
forgejo-lts-aarch64-linux> --- FAIL: TestWorkerPoolQueueActiveWorkers (1.93s)
forgejo-lts-aarch64-linux>     workerqueue_test.go:199:
forgejo-lts-aarch64-linux>         	Error Trace:	/build/source/modules/queue/workerqueue_test.go:199
forgejo-lts-aarch64-linux>         	Error:      	Not equal:
forgejo-lts-aarch64-linux>         	            	expected: 0
forgejo-lts-aarch64-linux>         	            	actual  : 1
forgejo-lts-aarch64-linux>         	Test:       	TestWorkerPoolQueueActiveWorkers
forgejo-lts-aarch64-linux>     workerqueue_test.go:215:
forgejo-lts-aarch64-linux>         	Error Trace:	/build/source/modules/queue/workerqueue_test.go:215
forgejo-lts-aarch64-linux>         	Error:      	Not equal:
forgejo-lts-aarch64-linux>         	            	expected: 0
forgejo-lts-aarch64-linux>         	            	actual  : 3
forgejo-lts-aarch64-linux>         	Test:       	TestWorkerPoolQueueActiveWorkers
forgejo-lts-aarch64-linux>     workerqueue_test.go:217:
forgejo-lts-aarch64-linux>         	Error Trace:	/build/source/modules/queue/workerqueue_test.go:217
forgejo-lts-aarch64-linux>         	Error:      	Not equal:
forgejo-lts-aarch64-linux>         	            	expected: 1
forgejo-lts-aarch64-linux>         	            	actual  : 2
forgejo-lts-aarch64-linux>         	Test:       	TestWorkerPoolQueueActiveWorkers
```
