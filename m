From: "BenWithJamInn" <BenWithJamInn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pureref: fix fetching pinned version
Date: Fri, 20 Nov 2026 00:04:37 +0000
Message-ID: <590021.c7025793948@nixpkgs.nixlore.dev>
In-Reply-To: <590021@nixpkgs.nixlore.dev>
References: <590021@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590021#issuecomment-7025793948
X-GitHub-Login: BenWithJamInn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@husjon I believe its because only the download script is changed, the output path is the same so the package is skipped in nixpkgs-review.
