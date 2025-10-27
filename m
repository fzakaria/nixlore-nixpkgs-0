From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qt6.qtbase: fix build on Darwin by preferring frameworks
Date: Mon, 27 Oct 2025 07:22:21 +0000
Message-ID: <455458.c3449845659@nixpkgs.nixlore.dev>
In-Reply-To: <455458@nixpkgs.nixlore.dev>
References: <455458@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455458#issuecomment-3449845659
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The way we should do this is: merge this to master, then immediately revert on staging.
