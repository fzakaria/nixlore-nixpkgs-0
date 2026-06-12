From: "grandjeanlab" <grandjeanlab@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.python-fontconfig: fix build issue with dejavu
Date: Fri, 12 Jun 2026 19:13:04 +0000
Message-ID: <525462.c4694458268@nixpkgs.nixlore.dev>
In-Reply-To: <525462@nixpkgs.nixlore.dev>
References: <525462@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525462#issuecomment-4694458268
X-GitHub-Login: grandjeanlab
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Aleksanaa, you reviewed the previous PR for python-fontconfig by @ethancedwards8

would you maybe have a moment to review these corrections? 
the packages builds in and out, due to a test that needs to check fonts but sometimes pulls the wrong font out of the list at random. this seems to fix this behaviour.x

sorry, I dont know what is protocol for asking for review... new to this.
