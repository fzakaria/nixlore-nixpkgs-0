From: "tobim" <tobim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mpd: fix build on darwin
Date: Fri, 31 Oct 2025 23:55:46 +0000
Message-ID: <457144.c3475256258@nixpkgs.nixlore.dev>
In-Reply-To: <457144@nixpkgs.nixlore.dev>
References: <457144@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457144#issuecomment-3475256258
X-GitHub-Login: tobim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @tobim I checked your patch and it also worked. I've updated the branch.

Great, thanks! Please you drop the original commit instead of adding a revert and change the title of the final commit to something like:
```
mpd: fix build on darwin
```
