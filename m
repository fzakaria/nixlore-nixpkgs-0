From: "teutat3s" <teutat3s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] matrix-synapse: 1.146.0 -> 1.147.1
Date: Wed, 11 Feb 2026 03:38:26 +0000
Message-ID: <489140.r3782675947@nixpkgs.nixlore.dev>
In-Reply-To: <489140@nixpkgs.nixlore.dev>
References: <489140@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489140#pullrequestreview-3782675947
X-GitHub-Login: teutat3s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Does https://github.com/element-hq/synapse/pull/19417 mean we can remove this now?
```
pythonRemoveDeps = [ "setuptools-rust" ];
```

Or rather revert https://github.com/NixOS/nixpkgs/pull/481373?
