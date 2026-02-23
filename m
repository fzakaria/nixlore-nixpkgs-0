From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] lirc: split outputs, and patch several FHS issues
Date: Mon, 23 Feb 2026 07:06:34 +0000
Message-ID: <493000.c3943047051@nixpkgs.nixlore.dev>
In-Reply-To: <493000@nixpkgs.nixlore.dev>
References: <493000@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493000#issuecomment-3943047051
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the approval, I mainly asked for your review regarding the split outputs. `$out` contains many references to `$out/bin`, which makes splitting a `bin` output hard. I tried today a bit harder to split it never the less, and I gave up. I did however found out a few other small fixes that are still substantial which I'd like to get your review upon.

As for the `patchShebangs` topic - I'll leave that to another PR.
