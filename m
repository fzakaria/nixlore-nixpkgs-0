From: "phanirithvij" <phanirithvij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ghgrab: allow local networking on darwin
Date: Fri, 30 Oct 2026 18:05:04 +0000
Message-ID: <580941.c6529963053@nixpkgs.nixlore.dev>
In-Reply-To: <580941@nixpkgs.nixlore.dev>
References: <580941@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580941#issuecomment-6529963053
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Interesting that `sandbox = true` on darwin still allows network requests when `__darwinAllowLocalNetworking` is true. I assumed it should be relaxed.
