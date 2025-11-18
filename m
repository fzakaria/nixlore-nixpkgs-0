From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Remove html5lib from check phase dependencies
Date: Tue, 18 Nov 2025 23:16:33 +0000
Message-ID: <463002.c3549831873@nixpkgs.nixlore.dev>
In-Reply-To: <463002@nixpkgs.nixlore.dev>
References: <463002@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463002#issuecomment-3549831873
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

python314Packages is going to be recursed in #462746, so until that is merged, it will not receive much love.

Also from the other PR this will trigger 5000+ rebuilds.

Hence I am also closing this PR.
