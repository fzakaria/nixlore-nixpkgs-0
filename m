From: "Boosted-Bonobo" <Boosted-Bonobo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: go: go build with 1.25 no longer static
Date: Mon, 19 Jan 2026 09:46:12 +0000
Message-ID: <456953.c3767396743@nixpkgs.nixlore.dev>
In-Reply-To: <456953@nixpkgs.nixlore.dev>
References: <456953@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/456953#issuecomment-3767396743
X-GitHub-Login: Boosted-Bonobo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/NixOS/nixpkgs/issues/465283

Going through [release-25.11](https://github.com/NixOS/nixpkgs/commits/release-25.11?page=295) commit pages, it seems that it has stopped creating statically linked with commit 8d07138ad0e97c06da0aa5ea8359603bc9e087de because prior commit bda678976e43a9e614d9b61257e830408ec8cd30 is giving the desired result.
