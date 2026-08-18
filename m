From: "deadbaed" <deadbaed@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [26.05] opencloud: 7.2.0 -> 7.2.3, opencloud.web: 7.2.0 -> 7.1.4
Date: Tue, 18 Aug 2026 21:56:36 +0000
Message-ID: <553618.c5334543130@nixpkgs.nixlore.dev>
In-Reply-To: <553618@nixpkgs.nixlore.dev>
References: <553618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553618#issuecomment-5334543130
X-GitHub-Login: deadbaed
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you for the PR!

I was curious to know what happened on 7.2.1 and 7.2.2, and I noticed https://github.com/opencloud-eu/opencloud/pull/3122 (included in 7.2.2) which bumps the web assets to v7.1.4. The `opencloud-web` package on nixpkgs is at 7.2.0 (because the rolling release uses it).

Should the `opencloud-web` package be downgraded to 7.1.4 to follow what upstream packages?
