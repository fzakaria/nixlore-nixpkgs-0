From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] stdenv: assert that `env` is an attrset
Date: Fri, 18 Jul 2025 04:33:58 +0000
Message-ID: <426211.c3086689831@nixpkgs.nixlore.dev>
In-Reply-To: <426211@nixpkgs.nixlore.dev>
References: <426211@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426211#issuecomment-3086689831
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Note that `nixpkgs-vet` [now says](https://github.com/NixOS/nixpkgs/actions/runs/16358845642/job/46229956032?pr=426211) 

> The base branch is broken, but this PR fixes it. Nice job!

I'm not too worried. The way that the tool works is fragile with respect to certain core eval changes like this, and in most cases, resolves on merging.
