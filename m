From: "niklaskorz" <niklaskorz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] n8n: 2.6.4 -> 2.8.2
Date: Mon, 16 Feb 2026 17:15:45 +0000
Message-ID: <490983.c3909648122@nixpkgs.nixlore.dev>
In-Reply-To: <490983@nixpkgs.nixlore.dev>
References: <490983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490983#issuecomment-3909648122
X-GitHub-Login: niklaskorz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@gepbird I tried replacing it with nix-update-script together with the Github releases feature, but that has the same issue. I guess it shouldn't be too hard to sort the reply by version number though in the custom script. That being said, you don't have to fear a potential downgrade, see <https://nix-community.github.io/nixpkgs-update/nixpkgs-maintainer-faq/>:

> ### Version not newer
>
> If Nix's `builtins.compareVersions` does not think the "new" version is newer, it will not update.
