From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Obsidian: Crashes upon launch when using harper x86_64 linux
Date: Wed, 08 Jul 2026 16:44:04 +0000
Message-ID: <539153.c4917097741@nixpkgs.nixlore.dev>
In-Reply-To: <539153@nixpkgs.nixlore.dev>
References: <539153@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/539153#issuecomment-4917097741
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Probably the prebuilt bindings in the release archive (btime, get-fonts) are only compatible with Electron 40. So the electron_40 pin needs to be restored.
