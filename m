From: "2hexed" <2hexed@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] programs/zsh: add zsh-ai natural language command generator
Date: Fri, 16 Oct 2026 08:52:44 +0000
Message-ID: <574117.rc4292688713@nixpkgs.nixlore.dev>
In-Reply-To: <574117.rc4288864254@nixpkgs.nixlore.dev>
References: <574117@nixpkgs.nixlore.dev> <574117.rc4288864254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574117#discussion_r4292688713
X-GitHub-Login: 2hexed
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/zsh/zsh-ai.nix b/nixos/modules/programs/zsh/zsh-ai.nix

I understand why you'd say that and initially this I was only going to PR the package alone but since it requires manual intervention and already used by a fair amount of people, it'd be nicer to offer module options instead of having the user copy paste code and having to go through the upstream docs just to get it working. This way we ensure the plugin works as expected and all the config stays clean and understandable :D

Pls try this plugin out whenever you can, I personaly find this extension really helpful with managing my media server and complex file operations, I think people would love this as well, if not we can always just remove this in future :))
