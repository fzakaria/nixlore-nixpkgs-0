From: "colin-small" <colin-small@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: glycin in flatpak apps fails to launch, all SVG rendering broken, "Loader process exited early with status '1'Command"
Date: Tue, 14 Jul 2026 19:19:31 +0000
Message-ID: <535787.c4973056385@nixpkgs.nixlore.dev>
In-Reply-To: <535787@nixpkgs.nixlore.dev>
References: <535787@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/535787#issuecomment-4973056385
X-GitHub-Login: colin-small
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@etu I was able to figure out how to apply the upstream patch. It does indeed fix this issue for me. I think I will monitor the PR and then NixOS and hopefully it gets merged in the near future. I tested the patch in a VM and it worked but I had to compile everything which took quite a while etc.
