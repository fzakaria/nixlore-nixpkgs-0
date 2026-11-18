From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stalwart-keep: init at 1.0.2
Date: Wed, 18 Nov 2026 01:46:47 +0000
Message-ID: <587904.r5949625795@nixpkgs.nixlore.dev>
In-Reply-To: <587904@nixpkgs.nixlore.dev>
References: <587904@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587904#pullrequestreview-5949625795
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

1. Delete `.cargo/config.toml`, so it works on older CPUs.
2. Looks like it only builds on 64 bit platforms, so `badPlatforms = [ lib.systems.inspect.patterns.is32bit ];`

(With help from GPT-6.2-Sol)
