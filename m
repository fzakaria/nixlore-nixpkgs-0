From: "sempiternal-aurora" <sempiternal-aurora@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-25.11] j: 9.6.2 -> 9.7.1
Date: Tue, 28 Apr 2026 00:00:52 +0000
Message-ID: <513896.r4184891037@nixpkgs.nixlore.dev>
In-Reply-To: <513896@nixpkgs.nixlore.dev>
References: <513896@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513896#pullrequestreview-4184891037
X-GitHub-Login: sempiternal-aurora
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not sure this is acceptable for the release. The [changelog](https://code.jsoftware.com/wiki/System/ReleaseNotes/J9.7) implies that there are breaking changes, especially with regards to locales and some earlier silent failures are now explicit errors. I'm not sure how relevant these are, given I've never used `j`, but it's something to consider. Regardless, the package builds fine on my system.
