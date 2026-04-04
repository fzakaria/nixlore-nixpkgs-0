From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.gitlineage: init at 0-unstable-2026-02-14
Date: Sat, 04 Apr 2026 15:53:58 +0000
Message-ID: <506369.c4187310927@nixpkgs.nixlore.dev>
In-Reply-To: <506369@nixpkgs.nixlore.dev>
References: <506369@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506369#issuecomment-4187310927
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Did you use the `vimPluginsUpdater` script to add this package?
> 
> No, I did it manually, but I did it correctly this time. Thanks :)

Not quite. Normally, the script should generate a snippet in `generated.nix`. This is not the case here. Your patch only changes `vim-plugin-names`.
