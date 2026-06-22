From: "mvnetbiz" <mvnetbiz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] makeInitrd{,NG}: fix lz4 executable path
Date: Mon, 22 Jun 2026 10:00:58 +0000
Message-ID: <534198.c4767099532@nixpkgs.nixlore.dev>
In-Reply-To: <534198@nixpkgs.nixlore.dev>
References: <534198@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534198#issuecomment-4767099532
X-GitHub-Login: mvnetbiz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not sure if the outputs of pkgs.lz4 should be re-ordered to have `out` first or if this is the best solution? It seems the other compressors in this file work, but perhaps all of them should be changed the same way if the default output containing /bin is not a robust assumption going forward?
