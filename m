From: "herbetom" <herbetom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] age: 1.3.2 -> 1.4.0
Date: Sun, 06 Dec 2026 12:22:45 +0000
Message-ID: <596128.c7457320125@nixpkgs.nixlore.dev>
In-Reply-To: <596128@nixpkgs.nixlore.dev>
References: <596128@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596128#issuecomment-7457320125
X-GitHub-Login: herbetom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After thinking a night about it: I'm okay with breaking `age-plugin-tpm` on stable in one form or another (so not really a change here).

The remaining question for me is only how we want potential users of that package to work around that decision. Do we tell them to
1. use an overlay or the like
2. provide an age_1_3 package and do something along the lines of the ugly stuff i drafted

I think there are benefits and downsides to both approaches.
