From: "con-f-use" <con-f-use@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: zls
Date: Mon, 09 Feb 2026 14:47:03 +0000
Message-ID: <488701.c3872170887@nixpkgs.nixlore.dev>
In-Reply-To: <488701@nixpkgs.nixlore.dev>
References: <488701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/488701#issuecomment-3872170887
X-GitHub-Login: con-f-use
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Same with superhtml, btw:

```
error: Cannot build '/nix/store/fa20hxbv707ghk5z5f55b5qbc5hx784q-superhtml-0.6.2.drv'.
       Reason: builder failed with exit code 1.
       Output paths:
         /nix/store/4v2gkcnh9fgn2y8hwqq083s269skpv4q-superhtml-0.6.2
       Last 5 log lines:
       > Running phase: unpackPhase
       > unpacking source archive /nix/store/fqw7n8ypbdhl0d9hk3vxjrqrfh557hsh-source
       > source root is source
       > Running phase: patchPhase
       > ln: failed to create symbolic link '/p': Permission denied
       For full logs, run:
         nix log /nix/store/fa20hxbv707ghk5z5f55b5qbc5hx784q-superhtml-0.6.2.drv
```
