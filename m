From: "newAM" <newAM@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/llama-cpp: Failed to create //.cache for shader cache (Read-only file system)---disabling.
Date: Tue, 09 Sep 2025 23:28:25 +0000
Message-ID: <441531.c3272598655@nixpkgs.nixlore.dev>
In-Reply-To: <441531@nixpkgs.nixlore.dev>
References: <441531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/441531#issuecomment-3272598655
X-GitHub-Login: newAM
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This can probably be fix by setting `CacheDirectory` in the service configuration.  I won't be able to get to it for a while.
