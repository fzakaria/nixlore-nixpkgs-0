From: "cameronraysmith" <cameronraysmith@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.gst-python: disable tests on darwin
Date: Wed, 29 Oct 2025 17:57:51 +0000
Message-ID: <456547.c3462886970@nixpkgs.nixlore.dev>
In-Reply-To: <456547@nixpkgs.nixlore.dev>
References: <456547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456547#issuecomment-3462886970
X-GitHub-Login: cameronraysmith
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I should just check myself, but is this rebased after https://github.com/NixOS/nixpkgs/pull/452540 was merged yesterday?

Compared to https://github.com/NixOS/nixpkgs/pull/452540#issuecomment-3452111730, this is consistent with solving the lingering problem identified there for python312 but not quite yet for python313 and surfacing an issue with cavalcade, but maybe this was just before #452540. Will search the [review build logs](https://github.com/cameronraysmith/nixpkgs-review-gha/actions/runs/18910732572).

Related: #431181. See https://github.com/NixOS/nixpkgs/pull/431181/files#r2469119098 .
