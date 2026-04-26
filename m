From: "cvengler" <cvengler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openbgpd: 6.8p0 -> 9.0 (+ refactorings)
Date: Sun, 26 Apr 2026 13:04:31 +0000
Message-ID: <509502.c4322088144@nixpkgs.nixlore.dev>
In-Reply-To: <509502@nixpkgs.nixlore.dev>
References: <509502@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509502#issuecomment-4322088144
X-GitHub-Login: cvengler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> You're going to need to squash these commits into 2. One for the package update and one for the refactor. see [commit-conventions](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#commit-conventions) :)
> 
> the names should be `openbgpd: 6.8p0 -> 9.0` and `openbgpd: refactor to ....`, or something like that

Done, although the pure bump commit in itself will not work because too much has changed in between these two versions (this is a bump of a 6 year old package after all) and trying to fix that is pointless IMO as almost all of this is replaced by the refactoring anyways. Tip of the branch (i.e. with the second commit applied) works and compiles like a charme though.
