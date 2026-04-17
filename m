From: "milas0" <milas0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/antigravity: init module
Date: Fri, 17 Apr 2026 15:49:18 +0000
Message-ID: <510915.c4269431370@nixpkgs.nixlore.dev>
In-Reply-To: <510915@nixpkgs.nixlore.dev>
References: <510915@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510915#issuecomment-4269431370
X-GitHub-Login: milas0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The eval is failing for the first commit since the commit where you add yourself to the maintainers list needs to be before the one where you use `with maintainers; [ milas ] `. Please change the order of the commits :)

Thanks, I fixed the order :)
