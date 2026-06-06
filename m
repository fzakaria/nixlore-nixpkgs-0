From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] qt6Packages: avoid using kdePackages
Date: Sat, 06 Jun 2026 17:56:07 +0000
Message-ID: <528151.c4639901187@nixpkgs.nixlore.dev>
In-Reply-To: <528151@nixpkgs.nixlore.dev>
References: <528151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528151#issuecomment-4639901187
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

kdePackages is special because it uses unified KDE tooling for package set maintenance. It should not be flattened.
