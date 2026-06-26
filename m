From: "TornaxO7" <TornaxO7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/crowdsec: refactor architecture
Date: Fri, 26 Jun 2026 10:27:00 +0000
Message-ID: <446307.c4808688504@nixpkgs.nixlore.dev>
In-Reply-To: <446307@nixpkgs.nixlore.dev>
References: <446307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446307#issuecomment-4808688504
X-GitHub-Login: TornaxO7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Alright, this PR continues in https://github.com/NixOS/nixpkgs/pull/535319.

The newer PR solves to additional things compared to this one:
- It fully uses `systemd.tmpfiles` for creating and removing the directories and files. So user should be able to set a different `config_dir` path or `data_dir` without breaking things.
- The `cscli` should have working auto completion now.
