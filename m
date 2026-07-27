From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.pythonMetadataCheckHook: add pythonMetadataCheckName escape-hatch
Date: Mon, 27 Jul 2026 15:00:20 +0000
Message-ID: <546295.c5092966484@nixpkgs.nixlore.dev>
In-Reply-To: <546295@nixpkgs.nixlore.dev>
References: <546295@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546295#issuecomment-5092966484
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If you like some variant having a different pname you can set `$pname` in `preCheck` or disable the hook entirely for that variant.
