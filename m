From: "pixelb" <pixelb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] coreutils: 9.9 -> 9.10
Date: Mon, 23 Feb 2026 20:10:00 +0000
Message-ID: <487081.c3947046305@nixpkgs.nixlore.dev>
In-Reply-To: <487081@nixpkgs.nixlore.dev>
References: <487081@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487081#issuecomment-3947046305
X-GitHub-Login: pixelb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@nwf is this repeatable for you.
I thought the "hangup" was from the environment being killed/restarted.
Can someone summarize what's happening please.
Is the test-suite hanging?
How reproducible is this?
If someone can repro, and the issue is a hang, can they do a pstree etc. to show what is hanging.
thanks

p.s. Note we don't build kill(1) by default in version 9.10,
so perhaps the testsuite is invoking a system kill in an unsupported way?
