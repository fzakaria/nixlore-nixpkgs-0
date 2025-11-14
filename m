From: "masrlinu" <masrlinu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: apx: fails to start, "One or more core components are not available."
Date: Fri, 14 Nov 2025 02:36:28 +0000
Message-ID: <445912.c3530567446@nixpkgs.nixlore.dev>
In-Reply-To: <445912@nixpkgs.nixlore.dev>
References: <445912@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/445912#issuecomment-3530567446
X-GitHub-Login: masrlinu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I created PR #461436, now if you add
```
virtualisation.podman.enable = true;
environment.systemPackages = with pkgs; [ apx ];
```
to your configuration, the command `apx subsystems new` works and all the default stacks and package managers are available.
