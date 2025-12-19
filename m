From: "stv0g" <stv0g@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] forgejo-runner: 11.3.1 -> 12.2.0
Date: Fri, 19 Dec 2025 08:51:30 +0000
Message-ID: <468244.c3674151945@nixpkgs.nixlore.dev>
In-Reply-To: <468244@nixpkgs.nixlore.dev>
References: <468244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468244#issuecomment-3674151945
X-GitHub-Login: stv0g
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have addressed @emilylange's comments:

- Squashed the two version bump commits
- Replaced `--prefix` with `--suffix` in the wrapper
- Replaced `git` with `gitMinimal`

Changes are force pushed.
