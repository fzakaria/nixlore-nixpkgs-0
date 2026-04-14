From: "JonnieCache" <JonnieCache@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: hyprlandPlugins.hyprexpo: build failure - fatal error: HookSystemManager.hpp: No such file or directory
Date: Tue, 14 Apr 2026 09:56:16 +0000
Message-ID: <503629.c4242991003@nixpkgs.nixlore.dev>
In-Reply-To: <503629@nixpkgs.nixlore.dev>
References: <503629@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/503629#issuecomment-4242991003
X-GitHub-Login: JonnieCache
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Per the above linked issue, debian is packaging hyprland-plugins 0.53 with a number of patches to build against hyprland 0.54. I have integrated them with the nix package on a branch here: https://github.com/JonnieCache/nixpkgs/tree/patch_hyprland_plugins

I haven't made a PR as this is a matter of packaging policy and so on which is somewhat beyond me, but it does work, all the plugins build and I am happily back to using hyprexpo again.
