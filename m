From: "wineee" <wineee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: deepin desktop: installation fails
Date: Fri, 07 Nov 2025 02:08:24 +0000
Message-ID: <459244.c3500163684@nixpkgs.nixlore.dev>
In-Reply-To: <459244@nixpkgs.nixlore.dev>
References: <459244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/459244#issuecomment-3500163684
X-GitHub-Login: wineee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is caused by the deepin development suite not being adapted to Qt 6.9.3; although Arch Linux provides a relevant fix patch, in NixOS 25.11 DDE has already been removed, so fixing it is of little value.

In the previous [discussion](https://github.com/NixOS/nixpkgs/issues/422090), although someone was once willing to take over, no one has made substantial maintenance efforts yet.

I suggest you switch to another desktop environment, if you still want to experience DDE, it’s best to use the Deepin distribution.
