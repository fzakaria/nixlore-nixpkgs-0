From: "torgeirsh" <torgeirsh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: dockerTools: buildLayeredImage fails due to missing $stdenv
Date: Tue, 02 Dec 2025 11:55:56 +0000
Message-ID: <455236.c3601665574@nixpkgs.nixlore.dev>
In-Reply-To: <455236@nixpkgs.nixlore.dev>
References: <455236@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/455236#issuecomment-3601665574
X-GitHub-Login: torgeirsh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems like it can also be worked around by importing nixpkgs from 25.05, and using dockerTools from there, but everything else from 25.11.
