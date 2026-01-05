From: "aaronjheng" <aaronjheng@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mysql-shell: 8.4.6 -> 8.4.8, mysql-shell-innovation: 9.4.0 -> 9.6.0
Date: Mon, 05 Jan 2026 08:14:06 +0000
Message-ID: <465893.c3709366851@nixpkgs.nixlore.dev>
In-Reply-To: <465893@nixpkgs.nixlore.dev>
References: <465893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465893#issuecomment-3709366851
X-GitHub-Login: aaronjheng
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> We don't use boost from homebrew

No, we don't.

> you probably mean that it isn't using the system provided boost."

When we have boost installed via Homebrew, upstream CMake files will do some checking for homebrew boost which will make nix build failed. Like I said, nothing that Nix can do about it.

Any suggestions about the comment?
