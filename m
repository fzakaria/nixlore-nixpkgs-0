From: "NetaliDev" <NetaliDev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] sesh: fixes version command
Date: Sat, 23 Aug 2025 00:00:04 +0000
Message-ID: <431945.c3215970895@nixpkgs.nixlore.dev>
In-Reply-To: <431945@nixpkgs.nixlore.dev>
References: <431945@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431945#issuecomment-3215970895
X-GitHub-Login: NetaliDev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

First of all: thanks for your contribution :D

Everything looks fine, but let's try to get the version check running: if it requires the `$HOME` environment variable, you could try to set `versionCheckKeepEnvironment = [ "HOME" ];` in the package. That should do the trick :)
