From: "Gordon01" <Gordon01@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] drogon: fix build on darwin
Date: Tue, 17 Nov 2026 19:35:52 +0000
Message-ID: <588927.c6958770259@nixpkgs.nixlore.dev>
In-Reply-To: <588927@nixpkgs.nixlore.dev>
References: <588927@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588927#issuecomment-6958770259
X-GitHub-Login: Gordon01
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

New tests start a local server. Seems like `__darwinAllowLocalNetworking = true;` is a common pattern in nixpkgs to solve this.

https://github.com/evanwporter/nixpkgs-review-gha/actions/runs/44033332907/job/133870284317#step:6:1649

`drogon> 20261117 06:50:39.129141 UTC 34367 FATAL Operation not permitted (errno=1) , Bind address failed at 0.0.0.0:8848 - Socket.cc:67`
