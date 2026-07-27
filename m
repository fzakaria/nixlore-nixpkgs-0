From: "ETCaton" <ETCaton@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] poppler: fix mat2 build on Darwin by backporting upstream bugfix
Date: Mon, 27 Jul 2026 13:20:51 +0000
Message-ID: <546126.c5091839489@nixpkgs.nixlore.dev>
In-Reply-To: <546126@nixpkgs.nixlore.dev>
References: <546126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546126#issuecomment-5091839489
X-GitHub-Login: ETCaton
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

graphite2 seems flakey, it keeps popping a timeout for at least one of linebreak, clusters, and featuremaptest by them running a hair over 3 seconds; I doubt it's related to this change
