From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] [WIP] dotnet: 10.0.0-rc.2.25502.107 -> 10.0.0, 9.0.10 -> 9.0.11, 8.0.21 -> 8.0.22
Date: Thu, 13 Nov 2025 12:30:39 +0000
Message-ID: <461120.c3527594503@nixpkgs.nixlore.dev>
In-Reply-To: <461120@nixpkgs.nixlore.dev>
References: <461120@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461120#issuecomment-3527594503
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've also been working on this in parallel

> Using https://github.com/NixOS/nixpkgs/pull/452225 as a bit of a guide here and need to figure out where a few things come from.

Essentially that all comes from running update.nix on 8/9/10 binary and source packages, but this time round there are some changes required to the update script.
