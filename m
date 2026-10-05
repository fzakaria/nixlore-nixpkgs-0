From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] php: enable strictDeps and __structuredAttrs
Date: Mon, 05 Oct 2026 20:17:33 +0000
Message-ID: <570443.r5419999235@nixpkgs.nixlore.dev>
In-Reply-To: <570443@nixpkgs.nixlore.dev>
References: <570443@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570443#pullrequestreview-5419999235
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

The derivation does not seem to contain anything that could be problematic. Also verified with a diffoscope that the output of `php85` is identical (modulo self-references).

Reviewed-by: jtojnar <jtojnar@users.noreply.github.com>
