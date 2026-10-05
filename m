From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openvswitch: disable tests on aarch64-linux
Date: Mon, 05 Oct 2026 22:17:11 +0000
Message-ID: <570538.c6004261342@nixpkgs.nixlore.dev>
In-Reply-To: <570538@nixpkgs.nixlore.dev>
References: <570538@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570538#issuecomment-6004261342
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@adamcstephens from the log it's not even clear why the author of the PR thought it failed in tests. It looks more like something at the final stages failed, after tests successfully retried. Not sure what happened there though. Does anyone have ideas?

Last messages:

```
Running phase: pytestcachePhase
Running phase: pytestRemoveBytecodePhase
```
