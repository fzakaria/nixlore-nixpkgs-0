From: "PatrickDaG" <PatrickDaG@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: firefly-iii: Wrong language
Date: Tue, 17 Feb 2026 10:14:57 +0000
Message-ID: <489039.c3913647645@nixpkgs.nixlore.dev>
In-Reply-To: <489039@nixpkgs.nixlore.dev>
References: <489039@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/489039#issuecomment-3913647645
X-GitHub-Login: PatrickDaG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> [@savyajha](https://github.com/savyajha) as far as I see, the lang files are [there](https://github.com/firefly-iii/firefly-iii/tree/main/resources?rgh-link-date=2026-02-17T08%3A05%3A19.000Z), maybe we can pull them after build? I don't know many about the build process that you are using, only an idea.

The lang folder contains only the en_US locale which is the only language our build currently supports.

> [@PatrickDaG](https://github.com/PatrickDaG) This would require pulling in the built tarball from upstream. Do you think we can switch to that?

I think it's quite easy to pull the translations from a release and copy them to our package. Might be a good idea.
