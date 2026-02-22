From: "dwt" <dwt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/nixpkgs.config: make use of the module defined in config.nix
Date: Sun, 22 Feb 2026 09:59:39 +0000
Message-ID: <489889.c3940619978@nixpkgs.nixlore.dev>
In-Reply-To: <489889@nixpkgs.nixlore.dev>
References: <489889@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489889#issuecomment-3940619978
X-GitHub-Login: dwt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Diff looks good to me; every time we have tried to add an option in this way, we've had to do a tree wide to find every user of it and adapt them from the `or null` pattern. I do expect that because this allows setting the default, there's going to be a set of places that need updating in that way. The second thing that's been run into with similar PRs is that there are many doors into Nixpkgs, and not everyone has this logic. 

Do you have any links / examples for this, so we can understand how this breaks or would break existing configurations?
