From: "eveeifyeve" <eveeifyeve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nix-user-chroot: init at 2.1.0
Date: Fri, 27 Mar 2026 14:54:12 +0000
Message-ID: <503995.c4143194119@nixpkgs.nixlore.dev>
In-Reply-To: <503995@nixpkgs.nixlore.dev>
References: <503995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503995#issuecomment-4143194119
X-GitHub-Login: eveeifyeve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 503995`
Commit: [`1d56009c09b4bfc886f9d0632bbc669a2be24c66`](https://github.com/NixOS/nixpkgs/commit/1d56009c09b4bfc886f9d0632bbc669a2be24c66) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/1d56009c09b4bfc886f9d0632bbc669a2be24c66..pull/503995/head))
Merge: [`5fa319c12670360869996bd59468b19702c1f0d7`](https://github.com/NixOS/nixpkgs/commit/5fa319c12670360869996bd59468b19702c1f0d7)

Logs: https://github.com/Eveeifyeve/nixpkgs-review-gha/actions/runs/23652155920

---
### `x86_64-linux`

  :x: 1 package failed to build:

- nix-user-chroot

---

Error logs: `x86_64-linux`

nix-user-chroot
<pre>
Usage: cp [-arPLHpfinlsTu] SOURCE DEST
or: cp [-arPLHpfinlsu] SOURCE... { -t DIRECTORY | DIRECTORY }

Copy SOURCEs to DEST

	-a	Same as -dpR
	-R,-r	Recurse
	-d,-P	Preserve symlinks (default if -R)
	-L	Follow all symlinks
	-H	Follow symlinks on command line
	-p	Preserve file attributes if possible
	-f	Overwrite
	-i	Prompt before overwrite
	-n	Don&#x27;t overwrite
	-l,-s	Create (sym)links
	-T	Refuse to copy if DEST is a directory
	-t DIR	Copy all SOURCEs into DIR
	-u	Copy only newer files
do not know how to unpack source archive /nix/store/qhl9rvysc80kh5z2b9c2d7vzq77wpqy2-source</pre>

---
### `aarch64-linux`

  :x: 1 package failed to build:

- nix-user-chroot

---

Error logs: `aarch64-linux`

nix-user-chroot
<pre>
Usage: cp [-arPLHpfinlsTu] SOURCE DEST
or: cp [-arPLHpfinlsu] SOURCE... { -t DIRECTORY | DIRECTORY }

Copy SOURCEs to DEST

	-a	Same as -dpR
	-R,-r	Recurse
	-d,-P	Preserve symlinks (default if -R)
	-L	Follow all symlinks
	-H	Follow symlinks on command line
	-p	Preserve file attributes if possible
	-f	Overwrite
	-i	Prompt before overwrite
	-n	Don&#x27;t overwrite
	-l,-s	Create (sym)links
	-T	Refuse to copy if DEST is a directory
	-t DIR	Copy all SOURCEs into DIR
	-u	Copy only newer files
do not know how to unpack source archive /nix/store/qhl9rvysc80kh5z2b9c2d7vzq77wpqy2-source</pre>
