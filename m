From: "CertainLach" <CertainLach@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Update_Request:_stalwart_0.15.5_=E2=86=92_0.16.0_(+ui,spamr?= =?utf-8?q?ules)?=
Date: Tue, 23 Jun 2026 17:25:43 +0000
Message-ID: <511880.c4781762933@nixpkgs.nixlore.dev>
In-Reply-To: <511880@nixpkgs.nixlore.dev>
References: <511880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/511880#issuecomment-4781762933
X-GitHub-Login: CertainLach
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I would propose that we just always have a oneshot service exposed that does that song and dance to transfer state to the latest stalwart and saves it to some folder in /var. Or gate it behind something like services.stalwart.migration.enable and have the "to" stalwart also configurable.

Trying to automate this will cause more problems than it resolves, look at the migration instructions.

There should be two versions of the nixos module, and not just `stateVersion`/`mkIf` stuff
