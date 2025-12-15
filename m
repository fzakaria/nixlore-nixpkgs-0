From: "Redhawk18" <Redhawk18@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: gale
Date: Mon, 15 Dec 2025 02:43:09 +0000
Message-ID: <468830.c3652663293@nixpkgs.nixlore.dev>
In-Reply-To: <468830@nixpkgs.nixlore.dev>
References: <468830@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/468830#issuecomment-3652663293
X-GitHub-Login: Redhawk18
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> this seems to be fixed by bumping to `1.11.1`, although after testing [#459342](https://github.com/NixOS/nixpkgs/pull/459342), i'm given a blank white screen on wayland
> 
> [@TomaSajt](https://github.com/TomaSajt) [@ToasterUwU](https://github.com/ToasterUwU) are either of you able to test `1.11.1` on wayland vs x11? im hesitant to merge otherwise

This could be a gpu driver thing, I've had issues like this before.
