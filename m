From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] systemd: v257.9 -> v258
Date: Thu, 02 Oct 2025 21:51:04 +0000
Message-ID: <427968.c3363338721@nixpkgs.nixlore.dev>
In-Reply-To: <427968@nixpkgs.nixlore.dev>
References: <427968@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427968#issuecomment-3363338721
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@philiptaron Looks like `udevCheckHook` needs the same `--resolve-names=late` treatment.

I'm putting on the last finishing touches and running the tests, once that's done I think this will be good to go.
