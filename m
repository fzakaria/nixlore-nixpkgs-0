From: "azahi" <azahi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] radare2: 6.1.2 -> 6.1.4 , add updateScript, versionCheckHook
Date: Tue, 21 Apr 2026 10:59:06 +0000
Message-ID: <511014.c4287992552@nixpkgs.nixlore.dev>
In-Reply-To: <511014@nixpkgs.nixlore.dev>
References: <511014@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511014#issuecomment-4287992552
X-GitHub-Login: azahi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is really strange because iaito returns the version correctly:
```
[azahi@eonwe:~/src/nixpkgs]$ /nix/store/f07hph00nw8pgyanafqnzpi599wsv221-iaito-6.1.4/bin/iaito -v
iaito 6.1.4
QThreadStorage: entry 8 destroyed before end of thread 0x55d4eb138830
QThreadStorage: entry 7 destroyed before end of thread 0x55d4eb138830
QThreadStorage: entry 3 destroyed before end of thread 0x55d4eb138830
QThreadStorage: entry 2 destroyed before end of thread 0x55d4eb138830

[azahi@eonwe:~/src/nixpkgs]$ echo $?
0
```
