From: "mschuwalow" <mschuwalow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] logsonic: init at 1.4.0
Date: Sun, 14 Jun 2026 01:03:56 +0000
Message-ID: <526824.rc3408838191@nixpkgs.nixlore.dev>
In-Reply-To: <526824.rc3407983048@nixpkgs.nixlore.dev>
References: <526824@nixpkgs.nixlore.dev> <526824.rc3407983048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526824#discussion_r3408838191
X-GitHub-Login: mschuwalow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/lo/logsonic/update.sh b/pkgs/by-name/lo/logsonic/update.sh

Looks like subpackage is actually an even better fit https://github.com/Mic92/nix-update/blob/507189e32cbce32e354ad0ff62210ccc15f48915/README.md?plain=1#L203.

Switched to it and removed the custom update script + source.nix. Tested the update locally using
```sh
nix-shell maintainers/scripts/update.nix --argstr package logsonic
```
