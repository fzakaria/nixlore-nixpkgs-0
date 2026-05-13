From: "andersk" <andersk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] debian-devscripts: Add missing dependencies
Date: Wed, 13 May 2026 00:40:50 +0000
Message-ID: <511906.c4436014139@nixpkgs.nixlore.dev>
In-Reply-To: <511906@nixpkgs.nixlore.dev>
References: <511906@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511906#issuecomment-4436014139
X-GitHub-Login: andersk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@7c6f434c The point of the tests is to verify that the scripts can load their dependencies, at least enough to run `--help` and `--version`.

- If a script with previously working `--help` and `--version` starts failing, we need to investigate it.
- If a script with previously failing `--help` and `--version` starts working, we need to remove it from the exclusion lists, so that if it later starts failing again, we’ll investigate it.
