From: "pcressant" <pcressant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: vscode/vscodium: accessibility signal sounds do not work without libpulseaudio
Date: Sat, 12 Sep 2026 01:23:52 +0000
Message-ID: <540782.c5642512555@nixpkgs.nixlore.dev>
In-Reply-To: <540782@nixpkgs.nixlore.dev>
References: <540782@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/540782#issuecomment-5642512555
X-GitHub-Login: pcressant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@eadwu @bobby285271 @johnrtitor @jefflabonte @wetrustinprize @oenu @yuannan

Just a quick update: I have now confirmed that the same issue also affects the official `vscode` package from nixpkgs, not only VSCodium.

Accessibility signal sounds do not work by default, while making `libpulseaudio` available at runtime restores them.

I don't know whether the proper fix belongs in the VS Code packaging, the common `buildVscode` wrapper, or Electron itself, so I'd prefer to leave that determination to the maintainers.

The important point is that this is reproducible with both VSCodium and VS Code on NixOS.
