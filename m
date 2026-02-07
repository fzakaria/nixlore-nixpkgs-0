From: "rwxd" <rwxd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] oxidized-exporter: init at 1.0.3
Date: Sat, 07 Feb 2026 11:38:24 +0000
Message-ID: <486949.c3864349088@nixpkgs.nixlore.dev>
In-Reply-To: <486949@nixpkgs.nixlore.dev>
References: <486949@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486949#issuecomment-3864349088
X-GitHub-Login: rwxd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Just judging by the github repo, I'm not sure if this is used and maintained enough to be included in nixpkgs:
> 
> https://github.com/NixOS/nixpkgs/tree/master/pkgs#quick-start-to-adding-a-package
> 
> > How realistic is it that it will be used by other people? It's good that nixpkgs caters to various niches, but if it's a niche of 5 people it's probably too small.
> 
> > Is the software actively maintained upstream? Especially packages that are security-critical, rely on fast-moving dependencies, or affect data integrity should see regular maintenance.
> 
> A `default.nix`/`flake.nix` in the upstream repo would probably be better than adding it to nixpkgs, especially since it's so simple to package. Not closing this outright though, feel free to disagree.

You’re right. It’s pretty niche. I considered nixpkgs because Oxidized itself is in nixpkgs (and has NixOS options).

I agree a `flake.nix`/`default.nix` in the upstream repo is the better fit here.
