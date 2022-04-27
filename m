From: "nlewo" <nlewo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: dockerTools: authentication and private repositories
Date: Wed, 27 Apr 2022 07:28:49 +0000
Message-ID: <30723.c1110644433@nixpkgs.nixlore.dev>
In-Reply-To: <30723@nixpkgs.nixlore.dev>
References: <30723@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/30723#issuecomment-1110644433
X-GitHub-Login: nlewo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We recently implemented image pulling from authenticated registries in nix2container:
https://github.com/nlewo/nix2container/blob/2cd391fc65847ea54e3657a491c379854b556262/default.nix#L67

Since `nix2container.pullImage` has been copied from `dockerTools`, it should be easy to apply this patch on `dockerTools`. 
However, i'm afraid providing credentials to derivations is a complex (and discussed) topic...
