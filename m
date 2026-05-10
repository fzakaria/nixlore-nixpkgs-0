From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] groff: add patch reverting problematic commit from upstream
Date: Sun, 10 May 2026 20:40:35 +0000
Message-ID: <514839.c4416295843@nixpkgs.nixlore.dev>
In-Reply-To: <514839@nixpkgs.nixlore.dev>
References: <514839@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514839#issuecomment-4416295843
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Yeah, I had no idea any real-world man pages that big existed, that people seriously use. Now I do.

One more example of [Hyrum's Law](https://www.hyrumslaw.com/). `man-db` and `groff` used to be so fast that we never needed to look at fixing all the issues with our manpage generation, and also people started to rely in how the `man 5 configuration.nix` works since it is such a convenient and fast way to list all options.

> I'm attaching a diff that applies to the 1.24.1 tag in groff Git. It reverts commit 732b07d499 and, because the reversion causes an automated test to fail, adds that test to the XFAIL list. That should keep your CI from getting angry.

Thanks, I applied your patch instead and force pushed for this branch.

I will merge this tomorrow if there is no further objections.
