From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python3Packages.watchdog: fd release tests failing (on non-nixos?)
Date: Sun, 04 Jan 2026 00:31:47 +0000
Message-ID: <476745.c3707481017@nixpkgs.nixlore.dev>
In-Reply-To: <476745@nixpkgs.nixlore.dev>
References: <476745@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/476745#issuecomment-3707481017
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Building as root in single user mode requires setting 
```
export NIX_REMOTE=daemon
```
