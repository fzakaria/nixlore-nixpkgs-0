From: "PedroHLC" <PedroHLC@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/steam: fails to launch
Date: Tue, 26 May 2026 11:21:45 +0000
Message-ID: <523427.c4543785128@nixpkgs.nixlore.dev>
In-Reply-To: <523427@nixpkgs.nixlore.dev>
References: <523427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/523427#issuecomment-4543785128
X-GitHub-Login: PedroHLC
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Someone, please push a PR deleting lines 221 until 229

https://github.com/NixOS/nixpkgs/blob/64c08a7ca051951c8eae34e3e3cb1e202fe36786/nixos/modules/programs/steam.nix#L221-L229

If the mentioned failure still happen, we may have to find a better way to fix it.

**Gamescope having its wrapper, as seen in its module, is still required**. The unnecessary one is this that lives in Steam's module.
