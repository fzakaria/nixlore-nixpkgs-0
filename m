From: "mbarneyjr" <mbarneyjr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] aws-cloudformation-languageserver: init at 1.12.0
Date: Fri, 19 Jun 2026 03:17:31 +0000
Message-ID: <489310.c4748212836@nixpkgs.nixlore.dev>
In-Reply-To: <489310@nixpkgs.nixlore.dev>
References: <489310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489310#issuecomment-4748212836
X-GitHub-Login: mbarneyjr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Per a review I've gotten on a [separate PR](https://github.com/NixOS/nixpkgs/pull/530479):

> The finalAttrs pattern is recommended for all new packages

> we can use tag here for a slightly more efficient download from GitHub

updating this package to use `finalAttrs` instead of `rec` and `tag` instead of `rev`
