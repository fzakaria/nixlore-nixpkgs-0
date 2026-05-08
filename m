From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zfs-replicate: 4.0.0 -> 4.1.0
Date: Fri, 08 May 2026 23:36:47 +0000
Message-ID: <518216.c4410597891@nixpkgs.nixlore.dev>
In-Reply-To: <518216@nixpkgs.nixlore.dev>
References: <518216@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518216#issuecomment-4410597891
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 518216`
Commit: `08f9ca912c0742bbad85551c38fbce128997a316`

---
### `x86_64-linux`

  :x: 4 packages failed to build:

- singularity
- singularity-overriden-nixos
- udocker
- udocker.dist

  :white_check_mark: 4 packages built:

- apptainer
- apptainer-overriden-nixos
- zfs-replicate
- zfs-replicate.dist

---
### `aarch64-linux`

  :x: 4 packages failed to build:

- singularity
- singularity-overriden-nixos
- udocker
- udocker.dist

  :white_check_mark: 4 packages built:

- apptainer
- apptainer-overriden-nixos
- zfs-replicate
- zfs-replicate.dist

---
### `x86_64-darwin`

  :white_check_mark: 2 packages built:

- zfs-replicate
- zfs-replicate.dist

---
### `aarch64-darwin`

  :white_check_mark: 2 packages built:

- zfs-replicate
- zfs-replicate.dist

---

Error logs: `x86_64-linux`

singularity
<pre> checking: namespace: CLONE_NEWUSER... yes
 checking: namespace: CLONE_NEWIPC... yes
 checking: namespace: CLONE_NEWNET... yes
 checking: namespace: CLONE_NEWUTS... yes
 checking: namespace: CLONE_NEWCGROUP... yes
 checking: feature: NO_NEW_PRIVS... yes
 checking: feature: MS_SLAVE... yes
 checking: feature: MS_REC... yes
 checking: feature: MS_PRIVATE... yes
 checking: user capabilities... yes
 checking: header linux/securebits.h... yes
 checking: header linux/capability.h... yes
 checking: libseccomp+headers... yes
 checking: squashfuse source... no

squashfuse source not found

Unless you are building --without-squashfuse you must &#x27;git clone --recurse-submodules&#x27;
or &#x27;git submodule update --init&#x27;.
</pre>

---

Error logs: `aarch64-linux`

singularity
<pre> checking: namespace: CLONE_NEWUSER... yes
 checking: namespace: CLONE_NEWIPC... yes
 checking: namespace: CLONE_NEWNET... yes
 checking: namespace: CLONE_NEWUTS... yes
 checking: namespace: CLONE_NEWCGROUP... yes
 checking: feature: NO_NEW_PRIVS... yes
 checking: feature: MS_SLAVE... yes
 checking: feature: MS_REC... yes
 checking: feature: MS_PRIVATE... yes
 checking: user capabilities... yes
 checking: header linux/securebits.h... yes
 checking: header linux/capability.h... yes
 checking: libseccomp+headers... yes
 checking: squashfuse source... no

squashfuse source not found

Unless you are building --without-squashfuse you must &#x27;git clone --recurse-submodules&#x27;
or &#x27;git submodule update --init&#x27;.
</pre>
