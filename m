From: "felbinger" <felbinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/20] netboxPlugins: add passthru.pluginName
Date: Tue, 21 Jul 2026 15:04:31 +0000
Message-ID: <531178.c5035661260@nixpkgs.nixlore.dev>
In-Reply-To: <531178@nixpkgs.nixlore.dev>
References: <531178@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531178#issuecomment-5035661260
X-GitHub-Login: felbinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is this the python import name? Maybe reuse that? not sure though

We only have it in the import check. The package name differs, which is the reason we'd like to add this in the first place.
