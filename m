From: "magneticflux-" <magneticflux-@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nginx: return nginx config formatter
Date: Thu, 28 May 2026 22:53:11 +0000
Message-ID: <510330.c4568990425@nixpkgs.nixlore.dev>
In-Reply-To: <510330@nixpkgs.nixlore.dev>
References: <510330@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510330#issuecomment-4568990425
X-GitHub-Login: magneticflux-
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like it accidentally depended on https://github.com/NixOS/nixpkgs/pull/498423 (which added the `--max-empty-lines` flag).
