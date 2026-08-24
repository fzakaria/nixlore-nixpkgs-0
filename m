From: "fxzzi" <fxzzi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] obs-studio: expose driver libraries to NVENC probe
Date: Mon, 24 Aug 2026 15:57:05 +0000
Message-ID: <551599.c5397821021@nixpkgs.nixlore.dev>
In-Reply-To: <551599@nixpkgs.nixlore.dev>
References: <551599@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551599#issuecomment-5397821021
X-GitHub-Login: fxzzi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Then override just OBS with cudaSupport. Something like this:

```nix
pkgs.obs-studio.override { cudaSupport = true; }
```

Closing this issue now because of ai slop.
