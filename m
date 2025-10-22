From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] top-level/by-name-overlay: remove optimization TODO
Date: Wed, 22 Oct 2025 12:23:20 +0000
Message-ID: <454148.c3432098893@nixpkgs.nixlore.dev>
In-Reply-To: <454148@nixpkgs.nixlore.dev>
References: <454148@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454148#issuecomment-3432098893
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With the latest change, the eval numbers look worse than before:

| metric                            |     mean_before |      mean_after |    mean_diff |   mean_pct_change |   p_value |   t_stat |
|-----------------------------------|-----------------|-----------------|--------------|-------------------|-----------|----------|
| time.cpu[^time.cpu]               |         21.0428 |         21.4617 |       0.4189 |            2.1648 |    0.0074 |   2.7912 |
| time.gc[^time.gc]                 |          2.2393 |          2.2412 |       0.0019 |            0.3367 |    0.9667 |   0.0419 |
| time.gcFraction[^time.gcFraction] |          0.1053 |          0.1031 |      -0.0022 |           -1.9559 |    0.1892 |  -1.3308 |
