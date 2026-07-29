From: "devurandom" <devurandom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python314Packages.dbt-semantic-interfaces: drop
Date: Wed, 29 Jul 2026 13:01:40 +0000
Message-ID: <517105.c5118098781@nixpkgs.nixlore.dev>
In-Reply-To: <517105@nixpkgs.nixlore.dev>
References: <517105@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517105#issuecomment-5118098781
X-GitHub-Login: devurandom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is this what causes "error: dbt-semantic-interfaces-0.10.5 not supported for interpreter python3.14" when I set `home.packages = with pkgs; [ (dbt.withAdapters (adapters: with adapters; [ dbt-postgres ])) ]` in my home manager configuration?  Does this mean that `dbt` is currently not available in NixOS unstable?
