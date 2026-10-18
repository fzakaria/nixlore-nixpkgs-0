From: "matthiasbeyer" <matthiasbeyer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yaziPlugins.bookmarks: patch to work with newer yazi
Date: Sun, 18 Oct 2026 08:18:51 +0000
Message-ID: <574998.r5562088202@nixpkgs.nixlore.dev>
In-Reply-To: <574998@nixpkgs.nixlore.dev>
References: <574998@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574998#pullrequestreview-5562088202
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

No, I am heavily against this.

The issue you linked is open for 4 months now. The last commit was one year ago. I am not too happy about switching the package to a different upstream, without proof that the other upstream is "blessed" by the yazi community and that they actually continue to maintain that package.

Switching the package to a fork is not the way to go here. I would rather pick the patches that fixed the issue and apply it to the original package here.
