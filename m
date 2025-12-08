From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] juce: 8.0.10 -> 8.0.11
Date: Mon, 08 Dec 2025 07:09:28 +0000
Message-ID: <467924.c3625329692@nixpkgs.nixlore.dev>
In-Reply-To: <467924@nixpkgs.nixlore.dev>
References: <467924@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467924#issuecomment-3625329692
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No need to revert this. We'll eventually have to bump JUCE, so we'll need to fix affected packages either way, but I wish maintainers got a heads up beforehand. This said, this can be fixed for both packages by bumping the `clap-juce-extensions` submodule, which is done in https://github.com/NixOS/nixpkgs/pull/468894.
