From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python3Packages.tensorflow: 2.19.0 -> 2.20.0
Date: Sun, 07 Sep 2025 15:19:27 +0000
Message-ID: <436579.c3263846139@nixpkgs.nixlore.dev>
In-Reply-To: <436579@nixpkgs.nixlore.dev>
References: <436579@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436579#issuecomment-3263846139
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Simplest reproducer is getting tensorflow and onnxruntime into a shell and then run

```
python3 -c "import tensorflow; import onnxruntime"
[...]
fish: Job 1, 'python3 -c "import tensorflow; …' terminated by signal SIGSEGV (Address boundary error)
```

Already matched protobuf, now trying abseil next.
