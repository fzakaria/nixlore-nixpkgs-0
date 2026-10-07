From: "pengolord" <pengolord@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.foundrytools-cli: init at 2.1.1
Date: Wed, 07 Oct 2026 18:34:03 +0000
Message-ID: <561803.c6044332013@nixpkgs.nixlore.dev>
In-Reply-To: <561803@nixpkgs.nixlore.dev>
References: <561803@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561803#issuecomment-6044332013
X-GitHub-Login: pengolord
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Although this is a python package, it's seems that it's intended use is only to be a CLI, so it would fit better within `pkgs/by-name` :)

While true, this package is needed for some packages that require only other python packages, and I think it would be strange to have every dependency coming from pythonPackages except one.
