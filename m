From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-rebuild-ng: failure to copy the boot kernel image in the boot partition is not detected
Date: Sun, 15 Mar 2026 10:27:11 +0000
Message-ID: <500035.c4062727111@nixpkgs.nixlore.dev>
In-Reply-To: <500035@nixpkgs.nixlore.dev>
References: <500035@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/500035#issuecomment-4062727111
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry, I don't think `nixos-rebuild` should do this. I am not sure what does the copy to kernel to `/boot`, but those checks needs to be done there and if they fail we should just return -1 (this will cause `nixos-rebuild` to eventually fail).
