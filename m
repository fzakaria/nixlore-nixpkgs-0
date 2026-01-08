From: "RafaelKr" <RafaelKr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] netbird-ui: 0.61.0 -> 0.62.0
Date: Thu, 08 Jan 2026 12:20:07 +0000
Message-ID: <477874.c3723621543@nixpkgs.nixlore.dev>
In-Reply-To: <477874@nixpkgs.nixlore.dev>
References: <477874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477874#issuecomment-3723621543
X-GitHub-Login: RafaelKr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Release 0.62.0 adds support for an embedded IdP (Identity Provider) for the server component. Previously you always had to provide an external IdP like Zitadel, which adds a lot of complexity. See https://lukadeka.com/blog/setting-up-netbird-with-zitadel-on-nixos/ for an example configuration.

So the module documentation here should be adjusted: https://github.com/NixOS/nixpkgs/blob/f244e841501d61e8fda288c2a9f56ca46e4429de/nixos/modules/services/networking/netbird/server.md

I didn't use netbird before, I'm just planning to do so. So I'm not an expert who could update the documentation.
Maybe even the module configuration needs an adjustment to support the embedded IdP now.

CC @PatrickDaG (listed as maintainer) @nazarewk (you did the latest bigger adjustments to the module)
