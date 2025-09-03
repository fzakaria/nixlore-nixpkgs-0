From: "phaer" <phaer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Update_Request:_healthchecks_3.9_=E2=86=92_3.11?=
Date: Wed, 03 Sep 2025 08:54:26 +0000
Message-ID: <437520.c3248309825@nixpkgs.nixlore.dev>
In-Reply-To: <437520@nixpkgs.nixlore.dev>
References: <437520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/437520#issuecomment-3248309825
X-GitHub-Login: phaer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@amuttsch I've updated https://github.com/NixOS/nixpkgs/pull/438013 to fix the shell test, thanks for investigating. No need to hard-code the specific amount of automatically imported objects though, so it just uses assertIn now :)
