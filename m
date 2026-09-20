From: "Curious-r" <Curious-r@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] aerion: disable automatic updates for aerion-creds
Date: Sun, 20 Sep 2026 15:43:56 +0000
Message-ID: <564573.c5750823477@nixpkgs.nixlore.dev>
In-Reply-To: <564573@nixpkgs.nixlore.dev>
References: <564573@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564573#issuecomment-5750823477
X-GitHub-Login: Curious-r
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> https://hydra.nixos.org/build/345227726

Thanks for pointing this out!

I don't currently have access to a Darwin environment, so I can't reliably test or debug the linker issue. I'll leave the Darwin build marked as broken for now rather than introducing an untested fix. A contributor with a Darwin environment should be able to investigate the Wails/UniformTypeIdentifiers linker setup separately.
