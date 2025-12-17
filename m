From: "RoGreat" <RoGreat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] goverlay: 1.6.2 -> 1.6.4
Date: Wed, 17 Dec 2025 20:44:37 +0000
Message-ID: <471269.c3667085466@nixpkgs.nixlore.dev>
In-Reply-To: <471269@nixpkgs.nixlore.dev>
References: <471269@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471269#issuecomment-3667085466
X-GitHub-Login: RoGreat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looking at the code again, I see it's just a check to see if the library exists and isn't actually used.

> So just removing the check for it would work.

It'd be easier to ignore the warning and try to minimize patching.

> The user would've to install vkbasalt manually for the configuration to be usable. Are there any good alternatives, or is this fine?

I think for convenience this could be a program module. Load in things like mangohud, vkbasalt, etc. that need to be in the PATH to work.
