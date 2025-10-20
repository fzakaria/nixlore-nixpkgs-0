From: "Kitt3120" <Kitt3120@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: rocmPackages.hipblaslt
Date: Mon, 20 Oct 2025 20:37:36 +0000
Message-ID: <449880.c3423640591@nixpkgs.nixlore.dev>
In-Reply-To: <449880@nixpkgs.nixlore.dev>
References: <449880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/449880#issuecomment-3423640591
X-GitHub-Login: Kitt3120
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My bad, I thought this was about the `rocmPackages.hipblaslt` package. Running `nix-shell -p rocmPackages.aotriton`, it indeed does start building locally. `python313Packages.torchWithRocm` probably contains references to not only `rocmPackages.hipblaslt`, but also to `rocmPackages.aotriton`. hipblaslt has been fixed by this PR, while aotriton still builds locally, due to failing in hydra.
