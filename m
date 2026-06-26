From: "Uzlkav" <Uzlkav@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bisq1: init at 1.10.2
Date: Fri, 26 Jun 2026 05:24:12 +0000
Message-ID: <534826.r4576876005@nixpkgs.nixlore.dev>
In-Reply-To: <534826@nixpkgs.nixlore.dev>
References: <534826@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534826#pullrequestreview-4576876005
X-GitHub-Login: Uzlkav
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> About using the original name -- I think **bisq1** is better, because when the original name was chosen, Bisq 2 did not exist yet. Now that Bisq 2 exists and is already in Nixpkgs as "bisq2", bisq1 seems most appropriate. "Bisq v1" is also how the Bisq organization refers to it, such as in their recent blog post: https://bisq.network/blog/security-incident-post-mortem/

Sounds reasonable, was also wondering about the throw that was added in the drop commit, whether that should be converted to a rename alias or something, but it seems it's been cleaned out now, so I'm good with bisq1.

Changes look good, will build to test
