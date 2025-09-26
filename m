From: "msgilligan" <msgilligan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] openjdk25: init at 25+36
Date: Fri, 26 Sep 2025 14:53:12 +0000
Message-ID: <446346.r3272626610@nixpkgs.nixlore.dev>
In-Reply-To: <446346@nixpkgs.nixlore.dev>
References: <446346@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446346#pullrequestreview-3272626610
X-GitHub-Login: msgilligan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

I think jfx25u should be bumped to the latest, `-ga` version. There is also the `nixpkgs-vet` issue.

Oh, and nixpkgs-review failed on `aarch64-linux` for me. See below. (maybe the `-ga` version will fix it?)

Others than those things it looks good to me, but TBH I'm not familiar with the `openjdk` build.

I was also surprised to find that `jre25_minimal` was built on `aarch64-darwin`.  I'm assuming that was supposed to happen, but I had been under (the probably mistaken) assumption that `openjdk` was _always_ replaced by `zulu` on Darwin. I will investigate further (if for no other reason than to educate myself.)
