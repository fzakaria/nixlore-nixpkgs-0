From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] daisydisk: 4.3.1 -> 4.3.2
Date: Sat, 20 Dec 2025 10:11:12 +0000
Message-ID: <466741.c3677692251@nixpkgs.nixlore.dev>
In-Reply-To: <466741@nixpkgs.nixlore.dev>
References: <466741@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466741#issuecomment-3677692251
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I meant on CI, sorry.

Yea, the r-ryantm update bot only runs on linux, you can see the unsupported system in the logs: https://nixpkgs-update-logs.nix-community.org/daisydisk/2025-12-19.log.
Updating the package works fine on linux, but since building it is not possible, it doesn't create an update PR.
