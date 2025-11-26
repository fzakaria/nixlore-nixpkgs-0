From: "Steinhagen" <Steinhagen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python3Packages.proton-vpn-local-agent: Build fails on aarch64-linux due to (semi-)upstream issue
Date: Wed, 26 Nov 2025 20:14:29 +0000
Message-ID: <465173.c3583063686@nixpkgs.nixlore.dev>
In-Reply-To: <465173@nixpkgs.nixlore.dev>
References: <465173@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/465173#issuecomment-3583063686
X-GitHub-Login: Steinhagen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@themg95  Thanks for bringing that up! I haven't paid attention that they've hard-codded the architecture for some reason in that script...

Can you verify if the build is working as expected with this patch?
`nix build github:Steinhagen/nixpkgs/fix-proton-vpn-local-agent#python3Packages.proton-vpn-local-agent`

I don't have an aarch64 machine to test this myself...
