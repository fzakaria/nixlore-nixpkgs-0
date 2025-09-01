From: "fmbearmf" <fmbearmf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] widevine-cdm: refactor x86_64-linux to use official sources, add update script
Date: Mon, 01 Sep 2025 01:02:22 +0000
Message-ID: <438810.c3240581010@nixpkgs.nixlore.dev>
In-Reply-To: <438810@nixpkgs.nixlore.dev>
References: <438810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438810#issuecomment-3240581010
X-GitHub-Login: fmbearmf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> somewhere in the contributing it is written that meta should be last

done 👍

> Why do we use sha512?

unchanged, as per [the manual](https://nixos.org/manual/nixpkgs/stable/): "Upstream hash: use it when upstream provides sha256 or sha512."
let me know if i should change to sha256 anyways.

> Update scripts should not generate nix files... But just replacing `version = ".*"` and likewise url and hash should not be that difficult.

done 👍

> We should not try to predict the future if we cannot...

done 👍
