From: "adisbladis" <adisbladis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nixos-containers: actually eliminate costs if no containers are used
Date: Wed, 30 Jul 2025 02:55:24 +0000
Message-ID: <427001.c3134700766@nixpkgs.nixlore.dev>
In-Reply-To: <427001@nixpkgs.nixlore.dev>
References: <427001@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427001#issuecomment-3134700766
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I feel that avoiding proliferation of stateVersion’s issues is probably worth it given the low compatibility risk here, so long as we can prepare an appropriate assertion?

I personally don't care enough to argue about it, but I've seen NixOS deployments using declarative NixOS base systems with imperative containers deployed on top so I know just changing the default value would at least break a channel bump for a few users out there.

> I feel that avoiding proliferation of stateVersion’s issues is probably worth it given the low compatibility risk here, so long as we can prepare an appropriate assertion?

I don't see how `stateVersion` is at all problematic in this instance.
