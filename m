From: "pyrox0" <pyrox0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nodePackages.keyoxide: migrate from nodePackages
Date: Mon, 20 Oct 2025 20:01:50 +0000
Message-ID: <453924.rc2445986085@nixpkgs.nixlore.dev>
In-Reply-To: <453924.rc2445728996@nixpkgs.nixlore.dev>
References: <453924@nixpkgs.nixlore.dev> <453924.rc2445728996@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453924#discussion_r2445986085
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/node-packages/node-packages.nix b/pkgs/development/node-packages/node-packages.nix

I don't want to run `generate.sh`, because that updates the package set(and takes several hours), and I don't want to do that since it makes it harder to have several PRs in flight. Also, I've checked and no other packages are affected by this change, so it's not an issue if I don't use it.

Plus, the package set should, in my opinion, be frozen at this point. It's deprecated and terrible to maintain, we should be focused on moving things out, which requires not updating the package set on every PR. I've done what the script would have done, but manually because I can be more thorough.
