From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] beetsPackages.alternatives: 0.13.3 -> 0.13.4
Date: Fri, 03 Oct 2025 13:21:07 +0000
Message-ID: <445208.c3365665549@nixpkgs.nixlore.dev>
In-Reply-To: <445208@nixpkgs.nixlore.dev>
References: <445208@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445208#issuecomment-3365665549
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@dschrempf I suspect you are experiencing an issue due to an overlay in which you specify plugins. This is worth investigating. Could you please give more details on how do you build your beets? With/Without this patch. I will merge it anyway now that CI is green.
