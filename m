From: "JacoMalan1" <JacoMalan1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] eigenwallet: 2.0.3 -> 3.0.0-beta.8
Date: Fri, 08 Aug 2025 05:49:00 +0000
Message-ID: <431407.c3166653475@nixpkgs.nixlore.dev>
In-Reply-To: <431407@nixpkgs.nixlore.dev>
References: <431407@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431407#issuecomment-3166653475
X-GitHub-Login: JacoMalan1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Justification for updating to beta version?
@NickCao 

According to the developer, the beta tag here is only because windows binaries do not exist yet. This version is in fact much more stable than 2.0.3.

The 2.0.3 version attempts to download a binary that will obviously not run on Nix, and there is no way to stop it from doing that.
