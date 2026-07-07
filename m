From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fetchCargoVendor: make crates.io URL configurable
Date: Tue, 07 Jul 2026 11:46:49 +0000
Message-ID: <537057.c4903422212@nixpkgs.nixlore.dev>
In-Reply-To: <537057@nixpkgs.nixlore.dev>
References: <537057@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537057#issuecomment-4903422212
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I second @TomaSajt that `__structuredAttrs = true` should be done in a separate PR if not related to what this PR is changing, espeecially since changing `__structuredAttrs` could introduce behavioural changes identifiable only with `git bisect`.

Meanwhile, if we would like to make `fetchCargoVendor` acceppt multiple mirror URLs, we may want to enable `__structuredAttrs` first and then pass those URLs with either command-line flags or `$NIX_ATTRS_JSON_FILE`.
