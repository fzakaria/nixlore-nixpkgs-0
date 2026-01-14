From: "LunNova" <LunNova@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] rocmPackages: 6.4.3 -> 7.0.2
Date: Wed, 14 Jan 2026 15:50:29 +0000
Message-ID: <469378.c3750219664@nixpkgs.nixlore.dev>
In-Reply-To: <469378@nixpkgs.nixlore.dev>
References: <469378@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469378#issuecomment-3750219664
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Looks like `onnxruntime` can't parse the contents of `/nix/store/<hash>-clr-7.0.2/.info/version` using this PR. Problem appears to be a version number without at dash. The correct fix is unclear to me.

I've added a workaround which forces falling back to the version header which it can still understand. The workaround will be unneeded after #450587, or if that lands first I'll remove the workaround.
