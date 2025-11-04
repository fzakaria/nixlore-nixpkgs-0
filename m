From: "dotdoom" <dotdoom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/borgbackup: Add option createCommand
Date: Tue, 04 Nov 2025 17:54:56 +0000
Message-ID: <456803.c3487359888@nixpkgs.nixlore.dev>
In-Reply-To: <456803@nixpkgs.nixlore.dev>
References: <456803@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456803#issuecomment-3487359888
X-GitHub-Login: dotdoom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not sure I follow.  With the current implementation in `master` branch, the flags are supplied regardless of whether users set them or not.  With `import-tar`, supplying these flags will make the command fail.
