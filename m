From: "JuneStepp" <JuneStepp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ankiAddons.buildAnkiAddon: enable strictDeps
Date: Wed, 28 Jan 2026 18:37:38 +0000
Message-ID: <484722.c3813125510@nixpkgs.nixlore.dev>
In-Reply-To: <484722@nixpkgs.nixlore.dev>
References: <484722@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484722#issuecomment-3813125510
X-GitHub-Login: JuneStepp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > `extendDrvArgs`
> 
> Tbh I'm not sure what the difference is.

If we do it there and inherit it, explicitly setting `strictDeps = false` when calling `buildAnkiAddon` would work.
