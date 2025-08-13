From: "felschr" <felschr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] proton-authenticator: init at 1.0.0
Date: Wed, 13 Aug 2025 18:47:04 +0000
Message-ID: <429909.c3185082481@nixpkgs.nixlore.dev>
In-Reply-To: <429909@nixpkgs.nixlore.dev>
References: <429909@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429909#issuecomment-3185082481
X-GitHub-Login: felschr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> IMO, it should be marked as unsafe as well before merging, since there's a mismatch between what's being marketed and what's currently released.

Marking a package as insecure is done via `meta.knownVulnerabilities`. I don't think that's applicable here. `meta.sourceProvenance` already makes it clear that the package isn't built from source.
