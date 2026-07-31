From: "applePrincess" <applePrincess@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pixieditor: 2.1.1.5->2.1.2.2
Date: Fri, 31 Jul 2026 09:30:30 +0000
Message-ID: <547665.c5141438082@nixpkgs.nixlore.dev>
In-Reply-To: <547665@nixpkgs.nixlore.dev>
References: <547665@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547665#issuecomment-5141438082
X-GitHub-Login: applePrincess
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Dependency `DeviceId.Mac` was added in 2.x series https://github.com/PixiEditor/PixiEditor/blob/2.0.1.0/src/PixiEditor.MacOs/PixiEditor.MacOs.csproj
and is stil dependency at 2.0.1.19
https://github.com/PixiEditor/PixiEditor/blob/2.0.1.19/src/PixiEditor.MacOs/PixiEditor.MacOs.csproj

so naturally https://hydra.nixos.org/build/327083865 should fail to build but it succeeds to build. I don't know what change cased this behaviour change.
