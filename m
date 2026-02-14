From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] various: use finalAttrs instead of rec, part 1
Date: Sat, 14 Feb 2026 11:29:14 +0000
Message-ID: <489110.r3801603363@nixpkgs.nixlore.dev>
In-Reply-To: <489110@nixpkgs.nixlore.dev>
References: <489110@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489110#pullrequestreview-3801603363
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks, diff looks good.

(A small inconsistency I noticed is you hardcode the value of `pname` in some places, but leave it as `finalAttrs.pname` in others, but I don't want to broaden the scope.)

I wonder if we should target staging instead, or open this PR for both master and staging to not [cause annoying merge conflicts](https://github.com/NixOS/nixpkgs/pull/483962#issuecomment-3853352667). cc @K900 @quantenzitrone
