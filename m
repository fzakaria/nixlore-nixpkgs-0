From: "proux01" <proux01@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Overriding version does not work for several coqPackages
Date: Fri, 24 Apr 2026 09:40:35 +0000
Message-ID: <513029.c4312158213@nixpkgs.nixlore.dev>
In-Reply-To: <513029@nixpkgs.nixlore.dev>
References: <513029@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/513029#issuecomment-4312158213
X-GitHub-Login: proux01
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Indeed, adding a guard testing the version is not older than the switch to rocqPackages could be a solution. Feel free to open a PR.
