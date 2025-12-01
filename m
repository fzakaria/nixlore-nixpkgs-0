From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] age-plugin-xwing: init at 0.2.1
Date: Mon, 01 Dec 2025 16:00:39 +0000
Message-ID: <466779.r3525782340@nixpkgs.nixlore.dev>
In-Reply-To: <466779@nixpkgs.nixlore.dev>
References: <466779@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466779#pullrequestreview-3525782340
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Hi, thank you for your contribution, but we currently do not accept packages without explicit adoption. Especially considering that your package is a security component, we need to consider whether we should ship an immature implementation.

> We don't want to include projects that are too immature or are going to be abandoned immediately.

> How realistic is it that it will be used by other people? It's good that nixpkgs caters to various niches, but if it's a niche of 5 people it's probably too small. A good estimate is checking upstream issues and pull requests, or other software repositories. Library packages should have at least one dependent.

https://github.com/NixOS/nixpkgs/tree/master/pkgs#quick-start-to-adding-a-package
