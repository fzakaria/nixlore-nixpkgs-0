From: "georgewhewell" <georgewhewell@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: All user passwords removed after update
Date: Mon, 24 Nov 2025 18:49:46 +0000
Message-ID: <462033.c3572237795@nixpkgs.nixlore.dev>
In-Reply-To: <462033@nixpkgs.nixlore.dev>
References: <462033@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/462033#issuecomment-3572237795
X-GitHub-Login: georgewhewell
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@neirenoir i have experienced this (many) times before, it believe it's filesystem corruption from poweroff. if you check `/etc/shadow` it will be corrupted i think. i also don't really understand why that specific file would be corrupted since there shouldn't be any writes to it. i haven't seen the problem again since switching rootfs to zfs
