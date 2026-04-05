From: "mildsunrise" <mildsunrise@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: buildGoModule doesn't work in modules with old semantics + up-to-date dependencies
Date: Sun, 05 Apr 2026 12:33:52 +0000
Message-ID: <506926.c4188822655@nixpkgs.nixlore.dev>
In-Reply-To: <506926@nixpkgs.nixlore.dev>
References: <506926@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/506926#issuecomment-4188822655
X-GitHub-Login: mildsunrise
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, my bad, hadn't realized we supported non-vendored builds. Good to know :) Then mentioning that these cases need `proxyVendor = true` in those docs should be enough... Any reason why it's not on by default?
