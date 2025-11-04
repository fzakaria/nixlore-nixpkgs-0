From: "martinetd" <martinetd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rmfakecloud: 0.0.25 -> 0.0.26
Date: Tue, 04 Nov 2025 00:18:29 +0000
Message-ID: <457765.c3483161383@nixpkgs.nixlore.dev>
In-Reply-To: <457765@nixpkgs.nixlore.dev>
References: <457765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457765#issuecomment-3483161383
X-GitHub-Login: martinetd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(hm, I wonder why the x86_64 ofborg test failed...
```
 ERR_PNPM_EAGAIN  EAGAIN: resource temporarily unavailable, copyfile '/build/tmp.VTPxBWyGI4/v3/files/ff/d36f24430cb95840db92a1d20ca225fe120e1cf90d469bb6978b325bb11e0a5637b0a889f9b8aca51f2c10adc05e181787afdade40c477c04683291eec91c3' -> '/build/source/ui/node_modules/.pnpm/@eslint-community+regexpp@4.12.1/node_modules/@eslint-community/regexpp_tmp_72/index.d.ts'
Progress: resolved 280, reused 280, downloaded 0, added 279
ERROR: pnpm failed to install dependencies
```
seems to be the first failure but I could build fine locally, so I guess it was a temporary error...?
nixosTests.rmfakecloud also passed so belated-LGTM... thanks for merging!)
