From: "silmaril42" <silmaril42@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] add jalbum 37.7
Date: Sun, 20 Jul 2025 09:21:43 +0000
Message-ID: <426724.c3094387227@nixpkgs.nixlore.dev>
In-Reply-To: <426724@nixpkgs.nixlore.dev>
References: <426724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426724#issuecomment-3094387227
X-GitHub-Login: silmaril42
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry, I think I am lacking the git knowledge on how to rearrange the existing commits.
My only idea of how to clean this up would be creating a new PR.

About the commit you'd like me to remove: 
My original change to `maintainer-list.nix` led to a failing test because of formatting issues.
The commit was the result of running `nix-shell --run treefmt`.
I can see that we probably don't want to have all those whitespace changes in the PR.
How can I make sure the formatting is accepted by the test without reformatting the whole file?
