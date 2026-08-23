From: "MaxwellDupre" <MaxwellDupre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] textadept: update qt5 -> qt6
Date: Sun, 23 Aug 2026 09:44:56 +0000
Message-ID: <555186.c5385360528@nixpkgs.nixlore.dev>
In-Reply-To: <555186@nixpkgs.nixlore.dev>
References: <555186@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555186#issuecomment-5385360528
X-GitHub-Login: MaxwellDupre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I run nix fmt
path "/home/me/Documents/Nix/nixpkgs/pkgs/by-name/te/textadept" does not contain a 'flake.nix', searching up
INFO config: no tree root specified
INFO config: attempting to resolve tree root using git: git rev-parse --show-toplevel
INFO config: tree root: /home/dougal/Documents/Nix/nixpkgs
INFO formatter | keep-sorted: 1024 file(s) processed in 1.140895573s
INFO formatter | nixf-diagnose: 1024 file(s) processed in 4.810572301s
INFO formatter | nixf-diagnose: 1024 file(s) processed in 5.351325938s
INFO formatter | keep-sorted: 1024 file(s) processed in 393.374185ms
INFO formatter | nixf-diagnose: 1024 file(s) processed in 4.660351378s
INFO formatter | nixf-diagnose: 1024 file(s) processed in 4.95419913s
INFO formatter | nixf-diagnose: 1024 file(s) processed in 5.09607499s
INFO formatter | keep-sorted: 1024 file(s) processed in 88.666736ms
INFO formatter | nixf-diagnose: 1024 file(s) processed in 5.492415451s
INFO formatter | nixf-diagnose: 1024 file(s) processed in 5.598387432s
INFO formatter | keep-sorted: 1024 file(s) processed in 106.244096ms
INFO formatter | keep-sorted: 1024 file(s) processed in 155.44281ms
INFO formatter | keep-sorted: 1024 file(s) processed in 150.774244ms
INFO formatter | keep-sorted: 1024 file(s) processed in 248.657354ms
INFO formatter | editorconfig-checker[1]: 1024 file(s) processed in 4.262096377s
unexpected fault address 0x730255d212fb
fatal error: fault
[signal **SIGSEGV**: segmentation violation code=0x1 addr=0x730255d212fb pc=0x403549]

goroutine 1 gp=0x1534903901e0 m=19 mp=0x153490439808 [running]:
runtime.throw({0x8e78da?, 0x0?})
        runtime/panic.go:1229 +0x48 fp=0x153490b1f5e8 sp=0x153490b1f5b8 pc=0x489fe8
runtime.sigpanic()
        runtime/signal_unix.go:945 +0x285 fp=0x153490b1f648 sp=0x153490b1f5e8 pc=0x48bd65
memeqbody()
        internal/bytealg/equal_amd64.s:115 +0xe9 fp=0x153490b1f650 sp=0x153490b1f648 pc=0x403549
bytes.Equal(...)
        bytes/bytes.go:22
github.com/numtide/treefmt/v2/format.(*scheduler).submit(0x1534905a7a80, {0x925490, 0x15349047e6e0}, 0x153490d67540, {0x153490586fc0, 0x4, 0x4})
        github.com/numtide/treefmt/v2/format/scheduler.go:114 +0x266 fp=0x153490b1f718 sp=0x153490b1f650 pc=0x7b9b26
github.com/numtide/treefmt/v2/format.(*CompositeFormatter).Apply(0x1534905a7ac0, {0x925490, 0x15349047e6e0}, {0x1534905c4008, 0x400, 0x1534903d3760?})
        github.com/numtide/treefmt/v2/format/composite.go:94 +0x2fa fp=0x153490b1f838 sp=0x153490b1f718 pc=0x7b74da
github.com/numtide/treefmt/v2/cmd/format.Run(0x0?, 0x153490422b60, 0x15349053fb78?, {0x153490422c20, 0x0, 0x2})
        github.com/numtide/treefmt/v2/cmd/format/format.go:152 +0xa55 fp=0x153490b1faf0 sp=0x153490b1f838 pc=0x7bc035
github.com/numtide/treefmt/v2/cmd.runE(0x153490468780, 0x153490422b60, 0x15349052e008, {0x153490422c20, 0x0, 0x2})
        github.com/numtide/treefmt/v2/cmd/root.go:183 +0x866 fp=0x153490b1fc40 sp=0x153490b1faf0 pc=0x7bd966
github.com/numtide/treefmt/v2/cmd.NewRoot.func1(0x153490388600?, {0x153490422c20?, 0x7?, 0x8e712c?})
        github.com/numtide/treefmt/v2/cmd/root.go:37 +0x32 fp=0x153490b1fc80 sp=0x153490b1fc40 pc=0x7bd0b2
github.com/spf13/cobra.(*Command).execute(0x15349052e008, {0x1534903a2160, 0x2, 0x2})
        github.com/spf13/cobra@v1.10.2/command.go:1015 +0xb14 fp=0x153490b1fe28 sp=0x153490b1fc80 pc=0x5f18d4
github.com/spf13/cobra.(*Command).ExecuteC(0x15349052e008)
        github.com/spf13/cobra@v1.10.2/command.go:1148 +0x465 fp=0x153490b1ff18 sp=0x153490b1fe28 pc=0x5f2205
github.com/spf13/cobra.(*Command).Execute(0x1534903901e0?)
        github.com/spf13/cobra@v1.10.2/command.go:1071 +0x13 fp=0x153490b1ff30 sp=0x153490b1ff18 pc=0x5f1cf3
main.main()
        github.com/numtide/treefmt/v2/main.go:12 +0x18 fp=0x153490b1ff48 sp=0x153490b1ff30 pc=0x7bd9f8
runtime.main()
        runtime/proc.go:290 +0x2d5 fp=0x153490b1ffe0 sp=0x153490b1ff48 pc=0x454e75
runtime.goexit({})
        runtime/asm_amd64.s:1771 +0x1 fp=0x153490b1ffe8 sp=0x153490b1ffe0 pc=0x491581
...
