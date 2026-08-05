From: "jbedo" <jbedo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rPackages: strip dynamic libraries
Date: Wed, 05 Aug 2026 01:45:18 +0000
Message-ID: <542871.r4860313402@nixpkgs.nixlore.dev>
In-Reply-To: <542871@nixpkgs.nixlore.dev>
References: <542871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542871#pullrequestreview-4860313402
X-GitHub-Login: jbedo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

I checked the dependencies of `ggplot2` and there's a nice reduction in size for some of these:

|  package           | size (master) | size (pr) |
| -------------------|---------------|---------- |
| cli-3.6.6          | 2.3 MiB       | 1.9 MiB   |
| cpp11-0.5.5        | 1.0 MiB       | 1.0 MiB   |
| farver-2.1.2       | 5.9 MiB       | 2.5 MiB   |
| ggplot2-4.0.3      | 12.0 MiB      | 12.0 MiB  |
| glue-1.8.1         | 341.9 KiB     | 324.4 KiB |
| gtable-0.3.6       | 294.2 KiB     | 294.2 KiB |
| isoband-0.3.0      | 3.4 MiB       | 2.0 MiB   |
| labeling-0.4.3     | 68.3 KiB      | 68.2 KiB  |
| lifecycle-1.0.5    | 270.2 KiB     | 270.2 KiB |
| R6-2.6.1           | 109.3 KiB     | 109.3 KiB |
| RColorBrewer-1.1-3 | 60.5 KiB      | 60.5 KiB  |
| rlang-1.3.0        | 2.9 MiB       | 1.9 MiB   |
| S7-0.2.2           | 628.8 KiB     | 589.9 KiB |
| scales-1.4.0       | 1022.8 KiB    | 1022.8 KiB|
| vctrs-0.7.3        | 5.6 MiB       | 2.6 MiB   |
| viridisLite-0.4.3  | 1.3 MiB       | 1.3 MiB   |
| withr-3.0.3        | 310.9 KiB     | 310.9 KiB |

One last nit: can we rename the commit and pr to  `rPackages: strip dynamic libraries`. Good to merge afterwards.
