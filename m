From: "brendon-r" <brendon-r@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/gamemode: gamemode cannot set ioprio or something
Date: Thu, 29 Jan 2026 03:52:23 +0000
Message-ID: <433514.c3815331109@nixpkgs.nixlore.dev>
In-Reply-To: <433514@nixpkgs.nixlore.dev>
References: <433514@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/433514#issuecomment-3815331109
X-GitHub-Login: brendon-r
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've been seeing these in the output when I try to run Star Citizen using the nix-citizen module. The launcher freezes at some point and this is the last thing in the journal. Would love to know whether this is the cause but I'm not sure how to investigate further

I see you're also seeing messages that indicate gamemode is unable to set the split_lock_mitigate. You can get rid of that by adding your user to the `gamemode` group. https://www.reddit.com/r/linux_gaming/comments/1cx8py9/remember_to_add_the_user_to_gamemode_group_using/
