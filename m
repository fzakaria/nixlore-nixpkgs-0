From: "bandithedoge" <bandithedoge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] juce: build Projucer and add projucerHook
Date: Sun, 09 Nov 2025 13:13:21 +0000
Message-ID: <438027.c3508299206@nixpkgs.nixlore.dev>
In-Reply-To: <438027@nixpkgs.nixlore.dev>
References: <438027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438027#issuecomment-3508299206
X-GitHub-Login: bandithedoge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> IIUC, this is for packaging software that uses JUCE, but does not have it as a submodule. It allows you to have it not install Projucer, but instead install the plugins without needing an explicit installPhase.
> 
> Is that correct? Maybe it should be spelled out a bit more explicitly in the docs?

It's for packaging plugins that only use Projucer builds (`.jucer` files) instead of CMake, of which there are still a few out there. Example: https://github.com/dsmaugy/microbiome
