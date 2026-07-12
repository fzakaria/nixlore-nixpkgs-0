From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] waterfox-bin: init at 6.6.16.1
Date: Sun, 12 Jul 2026 23:38:02 +0000
Message-ID: <541154.c4953233062@nixpkgs.nixlore.dev>
In-Reply-To: <541154@nixpkgs.nixlore.dev>
References: <541154@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541154#issuecomment-4953233062
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Not sure what the policy is with new packages regarding binary vs from-source derivations.

According to [pkgs/README.md](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#quick-start-to-adding-a-package) building from source is actually preferred:

> Source-available software should be built from source where possible. Binary blobs risk supply chain attacks and vendored outdated libraries.

Also, comparing the diffs of #475318 and this PR I think the former is quite a bit simpler, so I would prefer to go with that one.
