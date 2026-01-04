From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] treewide: use overlays to pass a custom stdenv to buildPythonPackage / bulidPythonApplication
Date: Sun, 04 Jan 2026 19:19:57 +0000
Message-ID: <476401.r3625132002@nixpkgs.nixlore.dev>
In-Reply-To: <476401@nixpkgs.nixlore.dev>
References: <476401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476401#pullrequestreview-3625132002
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

> I had thought it would only be triggered after Nixpkgs 26.05 branch-off.

The "oldest supported release" gets bumped when the previous oldest supported release goes from "deprecated" to "unmaintained". It's not _directly_ linked to branch-off; it usually happens a month or two _after_ branch-off, IIUC.

I.e., 25.11 becomes the "oldest supported" at some point _during_ the 26.05 cycle.

> Sorry for causing the trouble.

We would've had to deal with this eventually, so no need to be sorry.

Thanks @leona-ya for handling it!

> I evaled nixpkgs locally with [...] you may want to do something similar. Otherwise it's almost impossible to find the failures.

Good idea. It'd need to allow for `pname` being missing, but I agree it makes the error much more useful.

Reviewed-by: MattSturgeon <MattSturgeon@users.noreply.github.com>
