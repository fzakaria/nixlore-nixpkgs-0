From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/step-ca: add extraArgs option for additional step-ca CLI flags
Date: Tue, 14 Jul 2026 14:17:41 +0000
Message-ID: <541493.r4695226432@nixpkgs.nixlore.dev>
In-Reply-To: <541493@nixpkgs.nixlore.dev>
References: <541493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541493#pullrequestreview-4695226432
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

* I think extraArgs should be a list, as it has better (merge) semantics.
* Commit message nit: "step-ca: ..." -> "nixos/step-ca: ..."
