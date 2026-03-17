From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] stoolap: init at 0.3.7
Date: Tue, 17 Mar 2026 17:03:06 +0000
Message-ID: <500725.rc2948263732@nixpkgs.nixlore.dev>
In-Reply-To: <500725.patch.cb3490463746@nixpkgs.nixlore.dev>
References: <500725@nixpkgs.nixlore.dev> <500725.patch.cb3490463746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500725#discussion_r2948263732
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix

Once again: maintainer entry commit  must _precede_ newly added content. The package commit won't evaluate, because the maintainer was added in the future
