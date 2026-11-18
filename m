From: "whispersofthedawn" <whispersofthedawn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] halloy: Enable Tor support
Date: Wed, 18 Nov 2026 13:17:02 +0000
Message-ID: <589822.c6979695371@nixpkgs.nixlore.dev>
In-Reply-To: <589822@nixpkgs.nixlore.dev>
References: <589822@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589822#issuecomment-6979695371
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

i very much appreciate this in principle :) ive actually been using a version of this using `.overrideAttrs` locally, and it's been very useful. it'd be great to have this upstream `withTor` option. only thing about it being on-by-default is that it does add a decent number of dependencies and build time to halloy, from what ive noticed. up to the `halloy` maintainers in nixpkgs if that's something they want, i think.
