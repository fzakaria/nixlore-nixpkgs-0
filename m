From: "transcaffeine" <transcaffeine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] matrix-synapse: 1.146.0 -> 1.147.1
Date: Thu, 12 Feb 2026 12:41:10 +0000
Message-ID: <489140.c3890727558@nixpkgs.nixlore.dev>
In-Reply-To: <489140@nixpkgs.nixlore.dev>
References: <489140@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489140#issuecomment-3890727558
X-GitHub-Login: transcaffeine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Does [element-hq/synapse#19417](https://github.com/element-hq/synapse/pull/19417) mean we can remove this now?
> 
> ```
> pythonRemoveDeps = [ "setuptools-rust" ];
> ```
> 
> Or rather revert #481373?

Just tested it and yes, it can be removed.
