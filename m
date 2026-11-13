From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [Backport release-26.05] kernel updates for 2026-11-10
Date: Fri, 13 Nov 2026 04:30:37 +0000
Message-ID: <586431.c6844008030@nixpkgs.nixlore.dev>
In-Reply-To: <586431@nixpkgs.nixlore.dev>
References: <586431@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586431#issuecomment-6844008030
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I assume this is why [we're getting](https://hydra.nixos.org/build/353169294/step/12/log/tail) this error now?
```
root module: sata_inic162x
modprobe: FATAL: Module sata_inic162x not found
```
The issue [does not](https://hydra.nixos.org/build/353183395) seem present on unstable.
