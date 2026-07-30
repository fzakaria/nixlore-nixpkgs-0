From: "3top1a" <3top1a@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: blender: crashes when using GPU rendering with HIP
Date: Thu, 30 Jul 2026 18:05:05 +0000
Message-ID: <530702.c5134505944@nixpkgs.nixlore.dev>
In-Reply-To: <530702@nixpkgs.nixlore.dev>
References: <530702@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/530702#issuecomment-5134505944
X-GitHub-Login: 3top1a
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tried it again, now I can open settings, but when I switch to HIP it aborts before it can write a crash dump.

```bash
$ blender --factory-startup
ERROR: something wrong with flag 'flagfile' in file '/build/source/src/gflags.cc'.  One possibility: file '/build/source/src/gflags.cc' is being linked both statically and dynamically into this executable.
blender: ../src/dispatch_common.c:885: epoxy_get_proc_address: Assertion `0 && "Couldn't find current GLX or EGL context.\n"' failed.
Aborted                    (core dumped) blender --factory-startup
```
