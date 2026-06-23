From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] tree-sitter: fix webUISupport build for 0.26.x
Date: Tue, 23 Jun 2026 20:11:10 +0000
Message-ID: <521961.c4783044718@nixpkgs.nixlore.dev>
In-Reply-To: <521961@nixpkgs.nixlore.dev>
References: <521961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521961#issuecomment-4783044718
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unfortunately the approach in this PR is not very good as naming other package sets in derivations is something we REALLY want to avoid, as it kills eval times. #534687 is on the right track.
