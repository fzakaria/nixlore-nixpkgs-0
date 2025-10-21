From: "samfundev" <samfundev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] [Backport release-25.05] grayjay: 5 -> 10
Date: Tue, 21 Oct 2025 22:03:41 +0000
Message-ID: <452706.c3429729545@nixpkgs.nixlore.dev>
In-Reply-To: <452706@nixpkgs.nixlore.dev>
References: <452706@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452706#issuecomment-3429729545
X-GitHub-Login: samfundev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> is this update backward compatible? Notably are plugins working with version 5 guaranteed to still work with version 10 ? See the policy here [`master`/CONTRIBUTING.md#changes-acceptable-for-releases](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md?rgh-link-date=2025-10-21T18%3A40%3A26Z#changes-acceptable-for-releases)

I've looked through the release notes and none of the changes mention breaking changes or requiring plugins to be updated. Looking at how a recent change was made to add support for new functionality in plugins, it looks like Grayjay checks for what functions are available in the plugin before using them to ensure compatibility with older plugins.
