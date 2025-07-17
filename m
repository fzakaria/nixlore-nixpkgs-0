From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: python3Packages.aider-chat
Date: Thu, 17 Jul 2025 00:31:06 +0000
Message-ID: <425560.c3081946569@nixpkgs.nixlore.dev>
In-Reply-To: <425560@nixpkgs.nixlore.dev>
References: <425560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/425560#issuecomment-3081946569
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> In the Nix sandbox, the tests never had access to the internet.

Ah. Right. 

Here's what makes me suspicious: this built fine on July 7 https://github.com/NixOS/nixpkgs/pull/423122 and stopped working some days later. Perhaps a git bisect is in order?
