From: "sjfalken" <sjfalken@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hyprshell: add missing libdrm headers
Date: Sat, 04 Apr 2026 00:55:03 +0000
Message-ID: <505711.c4185878480@nixpkgs.nixlore.dev>
In-Reply-To: <505711@nixpkgs.nixlore.dev>
References: <505711@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505711#issuecomment-4185878480
X-GitHub-Login: sjfalken
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've found that the issue does not come up when installing hyprshell+hyprland from nixpkgs, without using the flakes. When I use flakes for both, the issue pops up on my system. I don't have more time to work on it today, but it seems to be that the build process is behaving differently for building with flakes. I think it would be reasonable to postpone merging this PR into nixpkgs until the flake issue is worked out.
