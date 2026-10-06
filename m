From: "NyCodeGHG" <NyCodeGHG@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/26] rustplatform.cargoSetupHook: force common system libs
Date: Tue, 06 Oct 2026 16:54:51 +0000
Message-ID: <537108.c6021183475@nixpkgs.nixlore.dev>
In-Reply-To: <537108@nixpkgs.nixlore.dev>
References: <537108@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537108#issuecomment-6021183475
X-GitHub-Login: NyCodeGHG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Perhaps if someone compiles a list of packages affected we can start proactively working on fixing failures?

I ran my cargo-auditable scanning tool for these crates. I will create a tracking issue for the results.
There might be more not captured by this, and some of them could be false positives, the cargo auditable metadata is sadly not 100% accurate.
