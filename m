From: "Mag1cByt3s" <Mag1cByt3s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: wafw00f
Date: Wed, 08 Oct 2025 08:27:18 +0000
Message-ID: <449737.c3380341690@nixpkgs.nixlore.dev>
In-Reply-To: <449737@nixpkgs.nixlore.dev>
References: <449737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/449737#issuecomment-3380341690
X-GitHub-Login: Mag1cByt3s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

yes looks like `wafw00f` pulled in `python3.13-pluginbase` where then the tests failed due to `pytest`. The package `pluginbase` has no maintainer listed.
