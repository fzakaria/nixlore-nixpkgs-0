From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-25.05] asciidoctor-with-extensions: 2.0.23 -> 2.0.26
Date: Wed, 26 Nov 2025 18:08:00 +0000
Message-ID: <464714.c3582603692@nixpkgs.nixlore.dev>
In-Reply-To: <464714@nixpkgs.nixlore.dev>
References: <464714@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464714#issuecomment-3582603692
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The fix for that is to override bundlerApp's `ruby` to `ruby_3_4` (see #400243). Unfortunately, doing that breaks `asciidoctor-mathematical`!

As dropping `asciidoctor-mathematical` extension on 25.05 would be a breaking change, I think merging this PR as-is is the better option (as the warnings are not really breaking, and it's only for a month). What do you think?
