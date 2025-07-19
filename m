From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] various: avoid throwing for invalid platforms combinations in CI
Date: Sat, 19 Jul 2025 13:40:19 +0000
Message-ID: <426645.c3092357560@nixpkgs.nixlore.dev>
In-Reply-To: <426645@nixpkgs.nixlore.dev>
References: <426645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426645#issuecomment-3092357560
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This is a bit awkward, and I'm concerned it's a bit fragile of a solution. Nothing is to stop future contributions to reintroduce similar problems and I'm not sure how we can expect people to know about this concern.

Once https://github.com/NixOS/nixpkgs/pull/426629 is merged, CI would tell you that there is a problem if you introduced such a pattern again.
