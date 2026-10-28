From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kuna: init at 1.980
Date: Wed, 28 Oct 2026 06:00:42 +0000
Message-ID: <569190.c6461940632@nixpkgs.nixlore.dev>
In-Reply-To: <569190@nixpkgs.nixlore.dev>
References: <569190@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569190#issuecomment-6461940632
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Perhaps this should be marked as broken except x86_64-linux?  On aarch64-linux [it fails](https://hydra.nixos.org/build/350819086), and on aarch64-darwin it [was twice running](https://hydra.nixos.org/build/350819085#tabs-buildsteps) for very many hours (16+20h) before my manual cancel (waste of resources).
