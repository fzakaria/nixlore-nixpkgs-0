From: "mschneiderwng" <mschneiderwng@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] auto-multiple-choice: add missing dependency
Date: Wed, 03 Sep 2025 14:27:46 +0000
Message-ID: <439860.c3249499934@nixpkgs.nixlore.dev>
In-Reply-To: <439860@nixpkgs.nixlore.dev>
References: <439860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439860#issuecomment-3249499934
X-GitHub-Login: mschneiderwng
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Thanks! Can you clarify why this is needed?

The program does not start without it:

```
$ auto-multiple-choice
Can't locate Hash/Merge.pm in @INC (you may need to install the Hash::Merge module) (@INC entries checked: ...
at /nix/store/wx1yw387pz04nrkkfvm2wcmh1kl4fycz-auto-multiple-choice-1.7.0/share/perl5/AMC/TopicsTest.pm line 26.
BEGIN failed--compilation aborted at /nix/store/wx1yw387pz04nrkkfvm2wcmh1kl4fycz-auto-multiple-choice-1.7.0/share/perl5/AMC/TopicsTest.pm line 26.
Compilation failed in require at /nix/store/wx1yw387pz04nrkkfvm2wcmh1kl4fycz-auto-multiple-choice-1.7.0/share/perl5/AMC/Project.pm line 31.
BEGIN failed--compilation aborted at /nix/store/wx1yw387pz04nrkkfvm2wcmh1kl4fycz-auto-multiple-choice-1.7.0/share/perl5/AMC/Project.pm line 31.
Compilation failed in require at /nix/store/wx1yw387pz04nrkkfvm2wcmh1kl4fycz-auto-multiple-choice-1.7.0/lib/perl/AMC-gui.pl line 38.
BEGIN failed--compilation aborted at /nix/store/wx1yw387pz04nrkkfvm2wcmh1kl4fycz-auto-multiple-choice-1.7.0/lib/perl/AMC-gui.pl line 38.
```
