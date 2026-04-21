From: "lafrenierejm" <lafrenierejm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] polyml: drop old versions, migrate to by-name and various fixes.
Date: Tue, 21 Apr 2026 21:11:15 +0000
Message-ID: <509550.r4150797267@nixpkgs.nixlore.dev>
In-Reply-To: <509550@nixpkgs.nixlore.dev>
References: <509550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509550#pullrequestreview-4150797267
X-GitHub-Login: lafrenierejm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Builds successfully on aarch64-darwin. All three binaries are runnable.
```console
$ ./result/bin/poly --version
Poly/ML 5.9.2 Release
> %
```
```console
$ ./result/bin/polyc --help  
Usage: polyc [OPTION]... [SOURCEFILE]
Compile and link a Standard ML source file with Poly/ML.

   -b poly      Use 'poly' as compiler instead of /nix/store/67kvr9sfmrw7agqxvzb7wrpq6jn0sliw-polyml-5.9.2/bin/poly
   -c           Compile but do not link.  The object file is written to the source file with .o extension.
   -o output    Write the executable file to 'output'
   --help       Write this text and exit
```
```console
$ ./result/bin/polyimport --help

Missing import file name
-H <Initial heap size (MB)>
--minheap <Minimum heap size (MB)>
--maxheap <Maximum heap size (MB)>
--gcpercent <Target percentage time in GC (1-99)>
--stackspace <Space to reserve for thread stacks and C++ heap(MB)>
--gcthreads <Number of threads to use for garbage collection>
--debug <Debug options: checkmem, gc, x>
--logfile <Logging file (default is to log to stdout)>
--exportstats <Enable another process to read the statistics>
Debug options:
checkmem <Perform additional debugging checks on memory>
gc <Log summary garbage-collector information>
gcenhanced <Log enhanced garbage-collector information>
gcdetail <Log detailed garbage-collector information>
memmgr <Memory manager information>
threads <Thread related information>
gctasks <Log multi-thread GC information>
heapsize <Log heap resizing data>
x <Log X-windows information>
sharing <Information from PolyML.shareCommonData>
locks <Information about contended locks>
rts <General run-time system calls>
saving <Saving and loading state; exporting>
```

Reviewed-by: lafrenierejm <lafrenierejm@users.noreply.github.com>
