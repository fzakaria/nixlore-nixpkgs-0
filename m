From: "GraysonTinker" <GraysonTinker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] python3Packages.llama-cloud: 0.1.45 -> 1.6.0; upgrade dependents; drop deprecated packages
Date: Sat, 14 Mar 2026 19:47:12 +0000
Message-ID: <499644.c4061242490@nixpkgs.nixlore.dev>
In-Reply-To: <499644@nixpkgs.nixlore.dev>
References: <499644@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499644#issuecomment-4061242490
X-GitHub-Login: GraysonTinker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just pushed a lot of updates that should resolve a good number of the issues. There is an issue though.. `llama-index` depends on `llama-index-indices-managed-llama-cloud`, which is a deprecated package that relies on an old version of `llama-cloud`. Maybe I'm wrong, but I don't think we would keep an old version of a package for the sake of a single deprecated one? I'm not really so what to do so I'm going to draftify this for now.
