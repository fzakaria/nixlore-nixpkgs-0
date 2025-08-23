From: "Soveu" <Soveu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nsncd: /var/run/nscd/socket cannot be created
Date: Sat, 23 Aug 2025 06:16:23 +0000
Message-ID: <432251.c3216385105@nixpkgs.nixlore.dev>
In-Reply-To: <432251@nixpkgs.nixlore.dev>
References: <432251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/432251#issuecomment-3216385105
X-GitHub-Login: Soveu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
> sudo journalctl --boot=0 | grep 'var-run-watch'
[sudo] password for soveu:
Aug 23 08:04:33 gaming audit: CONFIG_CHANGE auid=4294967295 ses=4294967295 op=add_rule key="var-run-watch" list=4 res=1
Aug 23 08:04:35 gaming audit[1576]: SYSCALL arch=c000003e syscall=83 success=no exit=-30 a0=7ffd740fc800 a1=1ff a2=e a3=562535d0861b items=1 ppid=1 pid=1576 auid=4294967295 uid=994 gid=995 euid=994 suid=994 fsuid=994 egid=995 sgid=995 fsgid=995 tty=(none) ses=4294967295 comm="nsncd" exe="/nix/store/zk7kd2gpvl6f30pmj2z9dgv1ci961p6q-nsncd-1.5.2/bin/nsncd" key="var-run-watch"
Aug 23 08:04:35 gaming audit[1617]: SYSCALL arch=c000003e syscall=83 success=no exit=-30 a0=7fff3a4a42b0 a1=1ff a2=e a3=5564a131761b items=1 ppid=1 pid=1617 auid=4294967295 uid=994 gid=995 euid=994 suid=994 fsuid=994 egid=995 sgid=995 fsgid=995 tty=(none) ses=4294967295 comm="nsncd" exe="/nix/store/zk7kd2gpvl6f30pmj2z9dgv1ci961p6q-nsncd-1.5.2/bin/nsncd" key="var-run-watch"
Aug 23 08:04:35 gaming audit[1668]: SYSCALL arch=c000003e syscall=83 success=yes exit=0 a0=6bf746 a1=1ed a2=0 a3=0 items=2 ppid=1 pid=1668 auid=4294967295 uid=0 gid=0 euid=0 suid=0 fsuid=0 egid=0 sgid=0 fsgid=0 tty=(none) ses=4294967295 comm="NetworkManager" exe="/nix/store/q85gwl10dl7lg9v9j5bj70fdgzhw1klw-networkmanager-1.52.1/bin/NetworkManager" key="var-run-watch"
Aug 23 08:04:36 gaming audit[1873]: SYSCALL arch=c000003e syscall=83 success=no exit=-17 a0=45428e a1=1ed a2=7fff5ed04918 a3=0 items=1 ppid=1 pid=1873 auid=4294967295 uid=0 gid=0 euid=0 suid=0 fsuid=0 egid=0 sgid=0 fsgid=0 tty=(none) ses=4294967295 comm="gdm" exe="/nix/store/2s3hn7hrlkmpj4x6mxs01nvhvxsm4xbq-gdm-48.0/bin/gdm" key="var-run-watch"
Aug 23 08:05:08 gaming sudo[3138]:    soveu : TTY=pts/0 ; PWD=/home/soveu ; USER=root ; COMMAND=/run/current-system/sw/bin/ausearch -k var-run-watch
```
uhhh
