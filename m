From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/postgresql-backup: add backupAllExcept option
Date: Wed, 10 Sep 2025 16:00:39 +0000
Message-ID: <437170.c3275586551@nixpkgs.nixlore.dev>
In-Reply-To: <437170@nixpkgs.nixlore.dev>
References: <437170@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437170#issuecomment-3275586551
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ahh, I found my thought problem. I set in one of my modules databases to ensureDatabases. I am just going to move the option to there.
