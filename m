From: "nim65s" <nim65s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pymeshlab: move to python modules
Date: Fri, 07 Nov 2025 08:30:18 +0000
Message-ID: <459346.c3501274472@nixpkgs.nixlore.dev>
In-Reply-To: <459346@nixpkgs.nixlore.dev>
References: <459346@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459346#issuecomment-3501274472
X-GitHub-Login: nim65s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This made me realize that the python imports check are not started. I fixed that here: https://github.com/nim65s/nixpkgs/commit/80d612e3b0e82ee24628bb7c7959096f3c8719e6, maybe you can add this commit here ?

Sadly even if they had been correctly started, but with the wrong python version, they would have passed anyways, and therefore couldn't have spotted the issue you are working on.
