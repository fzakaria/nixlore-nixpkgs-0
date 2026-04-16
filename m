From: "httpdev" <httpdev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] davinci-resolve(-studio): install/fix auxillary applications and udev rules
Date: Thu, 16 Apr 2026 22:26:54 +0000
Message-ID: <508039.c4263824012@nixpkgs.nixlore.dev>
In-Reply-To: <508039@nixpkgs.nixlore.dev>
References: <508039@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508039#issuecomment-4263824012
X-GitHub-Login: httpdev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks, I honestly do not understand the suggestion. After the initial feedback I spent a lot of time structuring the PR into individual commits as requested. In fact it is much more fine-grained and documented than this PR, see [github.com/NixOS/nixpkgs/pull/370719/commits](https://github.com/NixOS/nixpkgs/pull/370719/commits).

It did require some refactoring of the wrapper functions, which this PR will most likely also need if all applications are to work correctly, as they do need different library search paths for the dependencies. Did anyone actually test the RAW player with an actual RAW file?

Also I don't understand the practice of claiming that PRs close issues such as my #366384 without getting any feedback from the person that created the issue. I would be very surprised if this PR works with a color panel, as they are much more finicky than the speed editor and as far as I can see the libraries don't get installed, as I explained in #366384.

I know that everyone is a volunteer - including myself - but even as a volunteer you do have an obligation not to waste others' time. All the time spent on this PR could have been avoided. I have spent considerable time testing everything, including with the actual hardware, and fixing multiple merge conflicts and version upgrades that occurred while waiting for feedback. After this extensive patch my PR would require almost a complete rewrite with the risk of it being another waste of time, which is beyond what I am willing to do. So I guess the community will have to live without these features, unless someone else wants to have a go at it.
