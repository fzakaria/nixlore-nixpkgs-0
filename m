From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/kanidm: set default package version to 1.8
Date: Wed, 28 Jan 2026 22:01:00 +0000
Message-ID: <476894.c3814152615@nixpkgs.nixlore.dev>
In-Reply-To: <476894@nixpkgs.nixlore.dev>
References: <476894@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476894#issuecomment-3814152615
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Please set relatedPackages and no default instead. We need the user to pick a versioned attribute to control when they're ready to migrate.
