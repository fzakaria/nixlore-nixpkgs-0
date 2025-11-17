From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mkDerivation: make allowedReference/allowedRequisites nullable when __structuredAttrs is true
Date: Mon, 17 Nov 2025 09:27:30 +0000
Message-ID: <462141.c3540769984@nixpkgs.nixlore.dev>
In-Reply-To: <462141@nixpkgs.nixlore.dev>
References: <462141@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462141#issuecomment-3540769984
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Why would I set these to `null` instead of `[]` to disable?

These two variables are the whitelists. `allowedReferences = [ ];` forbids this derivation from depending on any other packages.
