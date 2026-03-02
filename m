From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: systemd: Connection to the local host terminated.
Date: Mon, 02 Mar 2026 08:44:50 +0000
Message-ID: <493934.c3982969226@nixpkgs.nixlore.dev>
In-Reply-To: <493934@nixpkgs.nixlore.dev>
References: <493934@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/493934#issuecomment-3982969226
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh lol no need for adding a regression test, the `pam-lastlog` tests actually started failing on unstable due to this issue:

https://hydra.nixos.org/job/nixos/unstable/nixos.tests.pam-lastlog.x86_64-linux


Should these be a channel blocker? :hmm:
