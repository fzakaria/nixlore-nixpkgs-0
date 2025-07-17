From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: python3Packages.aider-chat
Date: Thu, 17 Jul 2025 00:25:02 +0000
Message-ID: <425560.c3081931021@nixpkgs.nixlore.dev>
In-Reply-To: <425560@nixpkgs.nixlore.dev>
References: <425560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/425560#issuecomment-3081931021
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > The snipped in this thread points to two https connection failures too right ?
> 
> Yes. A third-party file they were using for testing is no longer available.

In the Nix sandbox, the tests never had access to the internet.
