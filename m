From: "jchan-legendpower" <jchan-legendpower@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] cygwin: add a system builder with a working nix
Date: Mon, 05 Jan 2026 21:55:38 +0000
Message-ID: <447520.c3712220539@nixpkgs.nixlore.dev>
In-Reply-To: <447520@nixpkgs.nixlore.dev>
References: <447520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447520#issuecomment-3712220539
X-GitHub-Login: jchan-legendpower
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is there a channel you recommend using with this? It's a little bit challenging to use without being able to `nix-shell -p git` or whatever. I've tried `nixpkgs-unstable` and `nixos-25.11` but when I `nix-channel --update` it eventually fails with
```
$ nix-channel --update
unpacking 1 channels...
error: killing process 360: No such process
error: opening file '/var/store-key': No such file or directory
error: program '/nix/store/qy5n8rgdckbgfbbma5c5yhyq0jibrf4w-nix-x86_64-pc-cygwin-2.34pre20251217_b6add8dc+3/bin/nix-env' failed with exit code 1
```

For now I'm just adding packages to the system config and rebuilding but that's somewhat annoying.
