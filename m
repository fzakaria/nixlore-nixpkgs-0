From: "yuyuyureka" <yuyuyureka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: grafana.offlineCache: fails with hash mismatch
Date: Sun, 15 Feb 2026 11:17:26 +0000
Message-ID: <490623.c3904240387@nixpkgs.nixlore.dev>
In-Reply-To: <490623@nixpkgs.nixlore.dev>
References: <490623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/490623#issuecomment-3904240387
X-GitHub-Login: yuyuyureka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The yarn berry fetcher emulates the semantics of FOD for each single download to ensure that these kinds of changes are noticed early. May have to pin to a specific zlib-ng commit (like yarn does internally) for this to keep stable.
