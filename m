From: "rorosen" <rorosen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] [Backport release-25.11] k3s: update all packages
Date: Fri, 16 Jan 2026 20:59:35 +0000
Message-ID: <477410.c3761793381@nixpkgs.nixlore.dev>
In-Reply-To: <477410@nixpkgs.nixlore.dev>
References: <477410@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477410#issuecomment-3761793381
X-GitHub-Login: rorosen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In the end I marked the EOL `k3s_1_31` as broken in addition to removing the version check hook. The package builds but has limited functionality. As discussed, this is the preferred option to keep not EOL packages are up-to-date.
