From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] podman: replace `util-linux` with `util-linuxMinimal`
Date: Wed, 03 Sep 2025 21:51:23 +0000
Message-ID: <439435.c3250928169@nixpkgs.nixlore.dev>
In-Reply-To: <439435@nixpkgs.nixlore.dev>
References: <439435@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439435#issuecomment-3250928169
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This PR broke podman on darwin. Fix: https://github.com/NixOS/nixpkgs/pull/439995 (looks like no attempts to build on Darwin were done here?)
