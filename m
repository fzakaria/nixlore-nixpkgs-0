From: "boomshroom" <boomshroom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] php.services.default: init
Date: Tue, 12 Aug 2025 02:32:49 +0000
Message-ID: <430490.c3177491264@nixpkgs.nixlore.dev>
In-Reply-To: <430490@nixpkgs.nixlore.dev>
References: <430490@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430490#issuecomment-3177491264
X-GitHub-Login: boomshroom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> * i wish i had an abstracted interface to `tmpfiles`... 🤔 there are [several](https://github.com/eweOS/pawprint) [basic](https://github.com/troglobit/finit/blob/master/src/tmpfiles.c) [implementations](https://github.com/nixos-bsd/mini-tmpfiles) around... but then again, maybe it isn't standardized enough accept as an interface yet

Worth also mentioning [smfh](https://github.com/feel-co/smfh). It's not compatible with `tmpfiles` manifests, but is closer to the existing format of `environment.etc` and home-manager's `home.file`, written as a json file.
