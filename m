From: "Infinidoge" <Infinidoge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Update_Request:_Discord_0.0.101_=E2=86=92_0.0.102?=
Date: Wed, 23 Jul 2025 23:41:32 +0000
Message-ID: <427910.c3111395597@nixpkgs.nixlore.dev>
In-Reply-To: <427910@nixpkgs.nixlore.dev>
References: <427910@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/427910#issuecomment-3111395597
X-GitHub-Login: Infinidoge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The order is a quirk of how things are backported.

The update was merged to master (see #426927), then backported to 25.05. The reason why stable has it and not unstable is because master filters into unstable automatically, while stable received the backport immediately.
