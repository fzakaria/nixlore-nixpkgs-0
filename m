From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] buildEnv: enable strictDeps
Date: Sun, 29 Nov 2026 18:36:46 +0000
Message-ID: <555734.c7260619742@nixpkgs.nixlore.dev>
In-Reply-To: <555734@nixpkgs.nixlore.dev>
References: <555734@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555734#issuecomment-7260619742
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> the diff lgtm - but have you observed any breakages as a result of the change?

Anecdotally, no. I used to do rebuilds of my system configurations with strictDeps/structuredAttrs by default and I didn't have any issues that I recall. I haven't done those in a while (months) but I just put on some fresh builds. It will still only give anecdata though, I'm not sure what the best way is to test this more thoroughly.
