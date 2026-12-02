From: "iedame" <iedame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] obs-studio-plugins.obs-aitum-multistream: 1.0.7 -> 1.0.10
Date: Wed, 02 Dec 2026 18:33:05 +0000
Message-ID: <595333.c7354776812@nixpkgs.nixlore.dev>
In-Reply-To: <595333@nixpkgs.nixlore.dev>
References: <595333@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595333#issuecomment-7354776812
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> My bad for missing this one. I just opened [#596554](https://github.com/NixOS/nixpkgs/pull/596554) which is a full modernisation of the plugin to go with the new aitum-stream-suite package.
> 
> Do you want to combine that into this PR?

No worries. Yours is more complete and you are taking care of the obs packages, so we should go ahead with yours. :)
The `prePatch` is the only difference between our PRs, but someone already mentioned that in your PR so please take a look.
