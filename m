From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bitwarden-desktop: fix flaky build
Date: Thu, 18 Dec 2025 00:06:36 +0000
Message-ID: <471830.c3667652926@nixpkgs.nixlore.dev>
In-Reply-To: <471830@nixpkgs.nixlore.dev>
References: <471830@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471830#issuecomment-3667652926
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't think this actually fixes the issue. The sass binary in the sass-embedded package cannot be executed after the update. Throwing patchelf on it fixes it though and I pushed it.

It doesn't also actual fail the build in all cases, but the login screen is not properly working.
