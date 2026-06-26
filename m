From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildFHSEnv: Enable structuredAttrs
Date: Fri, 26 Jun 2026 03:24:47 +0000
Message-ID: <535295.c4806098850@nixpkgs.nixlore.dev>
In-Reply-To: <535295@nixpkgs.nixlore.dev>
References: <535295@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535295#issuecomment-4806098850
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

sorry, meant to comment after this finished, but a lot of those packages use `requireFile` where you have to download a proprietary (often behind a login page) file to put in your store before it can build. those failures are expected and there's a nixpkgs-review bug that doesn't report them properly.
