From: "uninsane" <uninsane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mpv-unwrapped: set `dontVersionCheck = true;` for darwin
Date: Sat, 18 Apr 2026 11:52:35 +0000
Message-ID: <508606.c4273578900@nixpkgs.nixlore.dev>
In-Reply-To: <508606@nixpkgs.nixlore.dev>
References: <508606@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508606#issuecomment-4273578900
X-GitHub-Login: uninsane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[hydra](https://hydra.nixos.org/build/326562749) seems to build mpv for aarch64-darwin without issue. is this a new issue, or some impurity (IIRC the nix build sandbox is weaker on darwin than on linux)?

well disabling the version check should be harmless, though given that Hydra's capable of running the version check i wonder if instructing the hook to invoke mpv with `--vo=null` or something might solve this just as well.
