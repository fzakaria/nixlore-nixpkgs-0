From: "jmbaur" <jmbaur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/boot: add boot.loader.efi.firmwareTimeout option
Date: Tue, 07 Apr 2026 05:18:18 +0000
Message-ID: <504257.c4196705086@nixpkgs.nixlore.dev>
In-Reply-To: <504257@nixpkgs.nixlore.dev>
References: <504257@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504257#issuecomment-4196705086
X-GitHub-Login: jmbaur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What is the EFI timeout variable used for? Is it implementation specific? Also, what are the semantics of tying the lifecycle of updating this variable to the activation of a NixOS config? I guess I'm thinking of certain `Boot*` EFI variables, that get updated by UEFI firmwares all the time and are difficult to manage declaratively, even if there was an attempt to do it from NixOS. If we are to do it at activation time, could we not use activationScripts? There was a big initiative awhile back by @nikstur to get rid of those.
