From: "dbreyfogle" <dbreyfogle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Backport_to_Stable:_github-copilot-cli_0.1.36_=E2=86=92_0.0?= =?utf-8?q?.328?=
Date: Sat, 25 Oct 2025 23:42:56 +0000
Message-ID: <455655.c3447869279@nixpkgs.nixlore.dev>
In-Reply-To: <455655@nixpkgs.nixlore.dev>
References: <455655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/455655#issuecomment-3447869279
X-GitHub-Login: dbreyfogle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> [@dbreyfogle](https://github.com/dbreyfogle) don't you think it would be also a good idea to update both to [v0.0.351](https://github.com/github/copilot-cli/releases/tag/v0.0.351) at the same time?

Upgrading to 0.0.350+ looks like it requires some changes to the packaging (https://github.com/NixOS/nixpkgs/pull/455605). Not sure if we should wait and add another backport once that PR is merged to master?
