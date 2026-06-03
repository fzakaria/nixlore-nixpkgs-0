From: "niklaskorz" <niklaskorz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_LibreChat:_Shared-agent_editor_can_globally_delete_owner's_?= =?utf-8?q?file_records_=E2=80=94_breaks_owner's_other_private_agents?=
Date: Wed, 03 Jun 2026 06:40:37 +0000
Message-ID: <527423.c4609758361@nixpkgs.nixlore.dev>
In-Reply-To: <527423@nixpkgs.nixlore.dev>
References: <527423@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/527423#issuecomment-4609758361
X-GitHub-Login: niklaskorz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unfortunately we're unable to backport librechat updates to 25.11 because it requires the newer npm fetcher (see https://github.com/NixOS/nixpkgs/pull/470517#issuecomment-4343397561). The package has already been marked as vulnerable on 25.11 by #513974.

26.05 and unstable have newer versions already and are not affected.
