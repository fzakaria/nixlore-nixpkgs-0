From: "Elec3137" <Elec3137@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/foot: add option xdg.serverAutostart, don't hardcode package
Date: Mon, 02 Mar 2026 15:12:12 +0000
Message-ID: <493708.c3984989839@nixpkgs.nixlore.dev>
In-Reply-To: <493708@nixpkgs.nixlore.dev>
References: <493708@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493708#issuecomment-3984989839
X-GitHub-Login: Elec3137
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I got deprecation warnings when I overrode the `src` attribute to update foot, setting `programs.foot.package` because the module hardcodes `pkgs.foot` for themes, not using the configured package. I'll add a commit to solve this here as  well.
