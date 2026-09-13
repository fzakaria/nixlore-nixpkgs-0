From: "schollz" <schollz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] croc: 11.1.0 -> 11.5.2
Date: Sun, 13 Sep 2026 16:40:32 +0000
Message-ID: <562700.c5654597757@nixpkgs.nixlore.dev>
In-Reply-To: <562700@nixpkgs.nixlore.dev>
References: <562700@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562700#issuecomment-5654597757
X-GitHub-Login: schollz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

correction: I recomend enabling local networking for darwin builds and keeping the interrupt test enabled. the port is derived from the process id, and the failure is a sandbox permission denial.

[proposed packaging fix](https://github.com/nixos/nixpkgs/pull/562700#discussion_r4000299293)
