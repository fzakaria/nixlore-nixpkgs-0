From: "arunoruto" <arunoruto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ctx7: init at 0.3.9
Date: Mon, 30 Mar 2026 16:58:32 +0000
Message-ID: <501343.c4156599579@nixpkgs.nixlore.dev>
In-Reply-To: <501343@nixpkgs.nixlore.dev>
References: <501343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501343#issuecomment-4156599579
X-GitHub-Login: arunoruto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

While playing with `nix-update` a bit, I noticed that the version regex value has to be separated from the from the flag itself. I fixed the problem so automated updates would work in the future. I also updated the package to the newest version.
