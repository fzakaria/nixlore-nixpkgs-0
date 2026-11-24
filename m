From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] libsepol, libselinux: enable strictDeps, structuredAttrs, fix pkgConfigModules, add testMetaPkgConfig
Date: Tue, 24 Nov 2026 18:08:34 +0000
Message-ID: <591376.c7140218363@nixpkgs.nixlore.dev>
In-Reply-To: <591376@nixpkgs.nixlore.dev>
References: <591376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591376#issuecomment-7140218363
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Feel free to add me as a reviewer for all of these.

I think you got them all, thanks. It looks like the Haskell part [is getting dealt with](https://github.com/NixOS/nixpkgs/pull/592570) (at least on the structuredAttrs side).
 
> Good idea on qt6. There's a rust/pythoncheck.sh shaped whole for gnome ;)

Yeah, we really need to get that script writer stuff over the finish line.

I took some inspiration from your goal and mostly cleared the path to `nix` as well (there are open PRs for whatever is left).
Biggest thing for both `nix` and `qt6` is `systemd` which needs special testing that I haven't gotten to work yet.
