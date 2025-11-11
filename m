From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Add better `lib.dirOf`
Date: Tue, 11 Nov 2025 16:34:15 +0000
Message-ID: <460086.c3517777620@nixpkgs.nixlore.dev>
In-Reply-To: <460086@nixpkgs.nixlore.dev>
References: <460086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/460086#issuecomment-3517777620
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Why not add a better `dirOf` to Nix? You definitely don't want to do this as a library function since it will be orders of magnitude slower.
