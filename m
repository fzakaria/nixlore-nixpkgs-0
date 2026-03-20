From: "jys1670" <jys1670@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: distrobox: version mismatch in sub-commands
Date: Fri, 20 Mar 2026 20:39:44 +0000
Message-ID: <500701.c4100838927@nixpkgs.nixlore.dev>
In-Reply-To: <500701@nixpkgs.nixlore.dev>
References: <500701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/500701#issuecomment-4100838927
X-GitHub-Login: jys1670
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Seems to be somewhat similar to [#478154](https://github.com/NixOS/nixpkgs/issues/478154), which was apparently fixed with [#489819](https://github.com/NixOS/nixpkgs/pull/489819), but I still have this issue today.

Did you create the container a while ago? This won’t fix old containers; however, any new ones created with `distrobox create` should not have hardcoded paths
