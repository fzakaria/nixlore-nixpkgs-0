From: "siraben" <siraben@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] solidtime-desktop: 0.2.7 -> 0.3.2, bump to electron v43
Date: Fri, 04 Sep 2026 05:34:52 +0000
Message-ID: <555567.r5109532541@nixpkgs.nixlore.dev>
In-Reply-To: <555567@nixpkgs.nixlore.dev>
References: <555567@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555567#pullrequestreview-5109532541
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Even after hash correction, the build still fails offline on `zod-validation-error`, since 949/1110 lock entries lack `resolved` URLs. Please regenerate the lockfile.
