From: "WolframCrem" <WolframCrem@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: snapraid
Date: Sat, 04 Apr 2026 21:17:32 +0000
Message-ID: <505793.c4187762520@nixpkgs.nixlore.dev>
In-Reply-To: <505793@nixpkgs.nixlore.dev>
References: <505793@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/505793#issuecomment-4187762520
X-GitHub-Login: WolframCrem
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Error reading file 'bench/disk1/DUP1' at offset 0 for size 1024. Invalid argument.
WARNING! Without a working disk1 disk, it isn't possible to continue.
Stopping to allow recovery. Try with 'snapraid check -f /DUP1'
Error reading file 'bench/disk3/a/+-p' at offset 0 for size 1024. Invalid argument.
WARNING! Without a working disk3 disk, it isn't possible to continue.
Stopping to allow recovery. Try with 'snapraid check -f /a/+-p'
Error reading file 'bench/disk3/a/+-p' at offset 1024 for size 1024. Invalid argument.
WARNING! Without a working disk3 disk, it isn't possible to continue.
Error reading file 'bench/disk2/STEP1' at offset 0 for size 1024. Invalid argument.
WARNING! Without a working disk2 disk, it isn't possible to continue.
Stopping to allow recovery. Try with 'snapraid check -f /STEP1'
Stopping to allow recovery. Try with 'snapraid check -f /a/+-p'
Error reading file 'bench/disk6/MOVE6' at offset 0 for size 1024. Invalid argument.
WARNING! Without a working disk6 disk, it isn't possible to continue.
Stopping to allow recovery. Try with 'snapraid check -f /MOVE6'
Error reading file 'bench/disk1/DUP2' at offset 0 for size 1024. Invalid argument.
WARNING! Without a working disk1 disk, it isn't possible to continue.
Stopping to allow recovery. Try with 'snapraid check -f /DUP2'
Error reading file 'bench/disk5/MOVE5' at offset 0 for size 1024. Invalid argument.
WARNING! Without a working disk5 disk, it isn't possible to continue.
Stopping to allow recovery. Try with 'snapraid check -f /MOVE5'
Error reading file 'bench/disk4/a/+10ho+yah5.x' at offset 0 for size 1024. Invalid argument.
WARNING! Without a working disk4 disk, it isn't possible to continue.
Stopping to allow recovery. Try with 'snapraid check -f /a/+10ho+yah5.x'
make[1]: *** [Makefile:1500: check-local] Error 1
make[1]: Leaving directory '/build/source'
make: *** [Makefile:1092: check-am] Error 2

More errors of the same problem, this can be bypassed by setting:
doCheck = false;

I'm not sure if disabling the checks is a good idea.
