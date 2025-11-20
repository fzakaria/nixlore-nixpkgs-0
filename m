From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: git.hq.sig7.se blocks connections due to overly strict rate limits
Date: Thu, 20 Nov 2025 13:14:57 +0000
Message-ID: <463147.c3558001133@nixpkgs.nixlore.dev>
In-Reply-To: <463147@nixpkgs.nixlore.dev>
References: <463147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/463147#issuecomment-3558001133
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> You certainly don't want to mirror this without automation.

This is not so clear: you only need to update the mirror when you update the package. 

> But when you mirror it to GitHub and implement automation in GHA - you are already blocked.

(Update automation, if there is some, should do rare (daily?) `git remote update` of a persistent clone, probably)
