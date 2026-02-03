From: "autra" <autra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] py3dtiles: init at 12.0.0
Date: Tue, 03 Feb 2026 11:25:29 +0000
Message-ID: <485301.c3840744552@nixpkgs.nixlore.dev>
In-Reply-To: <485301@nixpkgs.nixlore.dev>
References: <485301@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485301#issuecomment-3840744552
X-GitHub-Login: autra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Btw, I've noticed that the pytest tests are not being executed when running `nix-build`, even though `pytestCheckHook` has been added. If I remove the custom `installCheckPhase`, they are executed. So it seems there's something wrong here.
