From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] eigenwallet: use buildFHSEnv
Date: Sun, 03 Aug 2025 14:49:15 +0000
Message-ID: <428926.c3148474050@nixpkgs.nixlore.dev>
In-Reply-To: <428926@nixpkgs.nixlore.dev>
References: <428926@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428926#issuecomment-3148474050
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Eigenwallet on version 2.0.3 downloads the `monero-wallet-rpc` binary which

We happen to have this binary in `monero-cli`. Could you just patch this package to use this binary instead? `buildFHSEnv` is not very welcomed and mostly used for proprietary apps.
