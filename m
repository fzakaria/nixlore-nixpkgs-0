From: "ArmelClo" <ArmelClo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vship: init at 4.0.2
Date: Sun, 21 Dec 2025 14:10:42 +0000
Message-ID: <472730.c3678827906@nixpkgs.nixlore.dev>
In-Reply-To: <472730@nixpkgs.nixlore.dev>
References: <472730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472730#issuecomment-3678827906
X-GitHub-Login: ArmelClo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@StarryReverie 
> New package definitions are expected to be placed at `pkgs/by-name/` if applicable. I think this is doable for your packages.

At first, I wanted to do that in `pkgs/by-name/` but nixpkgs-vet threw me errors.
After some digging in the by-name README, I found this:
> Limitations
> Only top-level packages. This excludes packages for other package sets like pkgs.pythonPackages.*.

So, it seems not possible to put package sets inside the by-name folder, so I have to put them elsewhere (the current implementation) or change them to normal packages, but I'm not sure how?
