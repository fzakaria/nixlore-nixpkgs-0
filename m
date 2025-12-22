From: "waltmck" <waltmck@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zerofs: 0.22.1 -> 0.22.4
Date: Mon, 22 Dec 2025 21:06:22 +0000
Message-ID: <471543.c3684160510@nixpkgs.nixlore.dev>
In-Reply-To: <471543@nixpkgs.nixlore.dev>
References: <471543@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471543#issuecomment-3684160510
X-GitHub-Login: waltmck
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Zerofs 0.22.4 now fails to build with a hash mismatch, presumably because the release tag was moved. If this is upstream's general practice/policy, it might be prudent in the future to pin to a specific rev rather than to a tag that is subject to change.
