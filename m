From: "dramforever" <dramforever@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add packages for seadrive-fuse, seadrive-gui
Date: Sun, 07 Dec 2025 13:23:24 +0000
Message-ID: <468353.c3622053579@nixpkgs.nixlore.dev>
In-Reply-To: <468353@nixpkgs.nixlore.dev>
References: <468353@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468353#issuecomment-3622053579
X-GitHub-Login: dramforever
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- I noticed these two packages aren't on [Repology](http://repology.org). Consider using `nix-update-script` to get automatic updates: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#automatic-package-updates

There are also a few non-code problems

- Your commits are not associated with your GitHub user. This makes future automated tracking harder than necessary. You can either add your Git commit email address to your GitHub account, or redo the commits (with `--reset-author`) with the noreply address. For the latter, see here: https://docs.github.com/en/account-and-profile/reference/email-addresses-reference#your-noreply-email-address
- https://github.com/haiwen/seadrive-gui recommends using the same version of seafile-fuse and seafile-gui [^1]. Is this very important? I'm not sure whether this needs to be handled well.

[^1]: see https://github.com/haiwen/seadrive-fuse?tab=readme-ov-file#seadrive-fuse-1 and https://github.com/haiwen/seadrive-gui?tab=readme-ov-file#building
