From: "Elec3137" <Elec3137@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos-rebuild-ng: make --diff works with 'dry-activate'
Date: Tue, 24 Feb 2026 22:52:03 +0000
Message-ID: <493808.c3955178890@nixpkgs.nixlore.dev>
In-Reply-To: <493808@nixpkgs.nixlore.dev>
References: <493808@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493808#issuecomment-3955178890
X-GitHub-Login: Elec3137
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I noticed a possible incompatibility with `sudo-rs` in this branch, this isn't related to this pull request specifically but is slightly concerning; when pulling this nixpkgs branch and switching to it I got this warning on activation:
`sudo: preserving the entire environment is not supported, '--preserve-env' is ignored`
since I set `security.sudo-rs.enable = true;`

Will need to look into what is using `sudo --preserve-env` later, and why.
