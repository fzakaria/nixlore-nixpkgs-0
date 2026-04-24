From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] deno: 2.7.12 -> 2.7.13
Date: Fri, 24 Apr 2026 12:24:00 +0000
Message-ID: <512734.c4313111018@nixpkgs.nixlore.dev>
In-Reply-To: <512734@nixpkgs.nixlore.dev>
References: <512734@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512734#issuecomment-4313111018
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
tests/test_perspective_simple.py ..Fatal Python error: Segmentation fault

Current thread 0x00007fff317fa6c0 (most recent call first):
  File "/build/source/castero/database.py", line 335 in feeds
  File "/build/source/castero/database.py", line 550 in reload
  File "/nix/store/0r6k8xa2kgqyp3r4v2w7yrb80ma2iawm-python3-3.13.12/lib/python3.13/threading.py", line 995 in run
  File "/nix/store/0r6k8xa2kgqyp3r4v2w7yrb80ma2iawm-python3-3.13.12/lib/python3.13/threading.py", line 1044 in _bootstrap_inner
  File "/nix/store/0r6k8xa2kgqyp3r4v2w7yrb80ma2iawm-python3-3.13.12/lib/python3.13/threading.py", line 1015 in _bootstrap

Thread 0x00007fff127fc6c0 (most recent call first):
  File "/nix/store/2sh9wycafd1d88w11s3hylhnrll087qz-python3.13-mpv-1.0.8/lib/python3.13/site-packages/mpv.py", line 689 in _event_generator
  File "/nix/store/2sh9wycafd1d88w11s3hylhnrll087qz-python3.13-mpv-1.0.8/lib/python3.13/site-packages/mpv.py", line 934 in _loop
  File "/nix/store/0r6k8xa2kgqyp3r4v2w7yrb80ma2iawm-python3-3.13.12/lib/python3.13/threading.py", line 995 in run
  File "/nix/store/0r6k8xa2kgqyp3r4v2w7yrb80ma2iawm-python3-3.13.12/lib/python3.13/threading.py", line 1044 in _bootstrap_inner
  File "/nix/store/0r6k8xa2kgqyp3r4v2w7yrb80ma2iawm-python3-3.13.12/lib/python3.13/threading.py", line 1015 in _bootstrap
```

segfault in the `castero` tests, seen in hydra too in the not-too-distant past
cc: @TheRealKeto

https://hydra.nixos.org/build/325256652/nixlog/1

I think we're fine for linux :)
