From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.ocrmypdf: 16.11.1 -> 16.12.0
Date: Thu, 13 Nov 2025 01:21:50 +0000
Message-ID: <460811.c3524674502@nixpkgs.nixlore.dev>
In-Reply-To: <460811@nixpkgs.nixlore.dev>
References: <460811@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460811#issuecomment-3524674502
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I mean I would remove the upper bound but for some of the django dependencies it is regularly required to update them for paperless to conitnue to work as it seems to be the only project to use some of them and the errors you receive are at best puzzles. Unpinning more things makes it hard to notice what exactly is going wrong.
