From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.idna: 3.11 -> 3.13
Date: Thu, 23 Apr 2026 18:36:48 +0000
Message-ID: <512235.r4164938268@nixpkgs.nixlore.dev>
In-Reply-To: <512235@nixpkgs.nixlore.dev>
References: <512235@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512235#pullrequestreview-4164938268
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

- Diff LGTM
- Verified that `python3{13,14}Packages.idna` build on `x86_64-linux`
- Also built a few other packages that depend on `idna` (`x86_64-linux`), haven't seen any issues with those thus far either:
  - `python3{13,14}Packages.anyio`
  - `python3{13,14}Packages.httpx`
  - `python3{13,14}Packages.jsonschema`
  - `python3{13,14}Packages.requests`
  - `python3{13,14}Packages.rfc3986`
  - `python3{13,14}Packages.trio`
  - `python3{13,14}Packages.twisted`
  - `python3{13,14}Packages.urlextract`
  - `python3{13,14}Packages.yarl`

Reviewed-by: thunze <thunze@users.noreply.github.com>
