From: "jerith666" <jerith666@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] eclipses: generate the bundled JustJ JRE's cacerts from cacert
Date: Fri, 23 Oct 2026 12:07:41 +0000
Message-ID: <577595.r5627981490@nixpkgs.nixlore.dev>
In-Reply-To: <577595@nixpkgs.nixlore.dev>
References: <577595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577595#pullrequestreview-5627981490
X-GitHub-Login: jerith666
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

This bundled JRE can't run on NixOS anyway, but I suppose it's worth patching in case someone using nix-packaged eclipse outside of NixOS happens to execute it somehow.

I confirmed this builds locally and I can still launch eclipse.

Reviewed-by: jerith666 <jerith666@users.noreply.github.com>
