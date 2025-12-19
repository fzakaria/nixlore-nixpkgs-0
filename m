From: "konradmalik" <konradmalik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] roslyn-ls: 5.3.0-2.25603.1 -> 5.3.0-2.25604.5
Date: Fri, 19 Dec 2025 11:31:20 +0000
Message-ID: <471327.c3674715024@nixpkgs.nixlore.dev>
In-Reply-To: <471327@nixpkgs.nixlore.dev>
References: <471327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471327#issuecomment-3674715024
X-GitHub-Login: konradmalik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@zspher cool, I didn't know this was happening since I've never used razor. It's true that the current roslyn-ls doesn't know anything about razorExtensions.

It looks like we could add this support; maybe we could hide it under an override. We'll see. We should create an issue for that.

I also see that some potentially working workarounds for Nix users have been posted, so while this should be added, it's not critical at the moment.

https://github.com/NixOS/nixpkgs/issues/472357#issue-3747186340
