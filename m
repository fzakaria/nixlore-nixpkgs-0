From: "jimmidyson" <jimmidyson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] golangci-lint: Build with go 1.25
Date: Wed, 03 Sep 2025 07:05:50 +0000
Message-ID: <433687.c3247958030@nixpkgs.nixlore.dev>
In-Reply-To: <433687@nixpkgs.nixlore.dev>
References: <433687@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433687#issuecomment-3247958030
X-GitHub-Login: jimmidyson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@SuperSandro2000 so how can we move forward here? The version of golangci-lint from nixpkgs does not support go1.25. We have used package overrides locally to build it with 1.25, but that incurs a cost for every developer using it and it would be much better if we could support it in nixpkgs so we can benefit from the binary cache here.
