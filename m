From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/resolved: filter null values from config
Date: Wed, 29 Jul 2026 08:05:12 +0000
Message-ID: <546801.c5114836247@nixpkgs.nixlore.dev>
In-Reply-To: <546801@nixpkgs.nixlore.dev>
References: <546801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546801#issuecomment-5114836247
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Lgtm. I wish we could encode "absent" as something native in the module system though. This footgun pops up in a lot of other config files as well.
