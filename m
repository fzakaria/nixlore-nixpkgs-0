From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opencv: 4.12.0 -> 4.13.0
Date: Tue, 13 Jan 2026 23:49:01 +0000
Message-ID: <479136.c3747052035@nixpkgs.nixlore.dev>
In-Reply-To: <479136@nixpkgs.nixlore.dev>
References: <479136@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479136#issuecomment-3747052035
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks! Indeed, it does seem to help. Here are the remaining failures now:
```
[  FAILED  ] 5 tests, listed below:
[  FAILED  ] Imgproc_ConnectedComponents.spaghetti_bbdt_sauf_stats
[  FAILED  ] Imgproc_ConnectedComponents.chessboard_even
[  FAILED  ] Imgproc_ConnectedComponents.chessboard_odd
[  FAILED  ] Imgproc_ConnectedComponents.maxlabels_8conn_even
[  FAILED  ] Imgproc_ConnectedComponents.maxlabels_8conn_odd
```
