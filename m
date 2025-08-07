From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: open-timeline-io: please rename to opentimelineio like the rest of the package repos
Date: Thu, 07 Aug 2025 13:04:53 +0000
Message-ID: <431288.c3164107270@nixpkgs.nixlore.dev>
In-Reply-To: <431288@nixpkgs.nixlore.dev>
References: <431288@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/431288#issuecomment-3164107270
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This looks like a good first issue. It involves moving the `pkgs/by-name/op/open-timeline-io/package.nix` file to `pkgs/by-name/op/opentimelineio/package.nix`, renaming the `pname` attribute inside the file to `opentimelineio`, and adding an alias to `pkgs/top-level/aliases.nix`.

This should be only take a few minutes, so I invite anyone reading this issue to open a pull request with these changes and link this issue there.
