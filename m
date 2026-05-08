From: "alejo7797" <alejo7797@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] macaulay2: init at 1.25.11
Date: Fri, 08 May 2026 02:16:42 +0000
Message-ID: <514876.rc3205825234@nixpkgs.nixlore.dev>
In-Reply-To: <514876.r4248046695@nixpkgs.nixlore.dev>
References: <514876@nixpkgs.nixlore.dev> <514876.r4248046695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514876#discussion_r3205825234
X-GitHub-Login: alejo7797
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ma/macaulay2/programs.patch b/pkgs/by-name/ma/macaulay2/programs.patch
> @@ -0,0 +1,40 @@
> [...]
> ++	env echo 'echo -- loading .gdb-files\n' >>$@
> + 	echo 'set environment LD_LIBRARY_PATH $(BUILTLIBPATH)/lib:$(LD_LIBRARY_PATH)' >>$@
> + 	echo 'file @pre_exec_prefix@/bin/M2@EXE@' >>$@
> +-	/bin/echo 'echo -- loaded .gdb-files\n' >>$@
> ++	env echo 'echo -- loaded .gdb-files\n' >>$@
> + clean::; rm -f .gdb-files
> + profile: gmon.out; LD_LIBRARY_PATH="$(BUILTLIBPATH)/lib:$(LD_LIBRARY_PATH)" gprof @pre_exec_prefix@/bin/M2@EXE@ >profile
> + clean::; rm -f profile

```suggestion
```
