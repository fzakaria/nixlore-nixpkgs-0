From: "me-and" <me-and@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] protoc-gen-buffa-packaging: init at 0.9.2
Date: Tue, 06 Oct 2026 11:16:56 +0000
Message-ID: <511580.r5427534985@nixpkgs.nixlore.dev>
In-Reply-To: <511580@nixpkgs.nixlore.dev>
References: <511580@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511580#pullrequestreview-5427534985
X-GitHub-Login: me-and
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(Picked a random open PR to review: I try to review at least one PR for every one I open.)

## Commentary

I note that, since this PR was created, the upstream package has updated to v0.9.2, so it might be worth bumping the version here before the package gets released.

I think it wasn't in the PR template when this PR was first created, but can you please confirm your changes complies with the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy)?

I'm not clear on what the tool actually does (and the upstream documentation has the LLM-characteristic of being simultaneously verbose and dense in a way I struggle to read). As such, I wouldn't be confident merging this into Nixpkgs myself.

Otherwise, everything looks good to me.

## Checklists

New package review checklist
Based on https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#new-packages

- [x] File paths match [guidelines](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#file-naming-and-organisation)
- [x] Package versioning matches [guidelines](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#versioning)
- [x] Package name meets [guidelines](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#commit-conventions)
- [x] Commit text meets [guidelines](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#commit-conventions)
- [x] Source is a [trusted mirror](https://github.com/NixOS/nixpkgs/blob/master/pkgs/build-support/fetchurl/mirrors.nix), official source or upstream-trusted source
- [x] Source uses an appropriate fetcher
- [ ] Metadata meets [guidelines](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#meta-attributes)
    - [x] Description (one sentence, no leading definite article, no package name, no terminal punctuation, factual)
    - [x] License (set and matches upstream)
    - [x] Source provenance (set if not building from source)
    - [x] Main program (set if appropriate)
    - [x] Maintainers set
- [x] Non-trivial packaging decisions documented
- [x] Patches upstreamed where possible
- [x] Typo &c. check
- [x] Checked with [`npb`](https://github.com/samestep/npb)
- [x] Binaries verified
    - *`./result/bin/protoc-gen-buffa-packaging <<<'{}'` produces an error I don't claim to understand*
    - *`/result/bin/protoc-gen-buffa-packaging </dev/null` produces output that looks like it might be meaningful to someone who knows the tool*
    - *I don't understand the tool well enough to test beyond that*

## [`npb`](https://github.com/samestep/npb/tree/v1.1.3) · aa48d347080940b8a2b8d2f48228674e280a3514 → 9457f2a9ae5fc2b23be29fabae2af1c2597374ce

Expand this for a reproducible command.
```sh
npb --base aa48d347080940b8a2b8d2f48228674e280a3514 --head 9457f2a9ae5fc2b23be29fabae2af1c2597374ce -s x86_64-linux
```
Expand this for a legend of all symbols below.
- ✅ = successfully built
- ❌ = failed to build
- 🚫 = dependency failed to build
- ❔ = couldn't try to build
- ⏩ = failed to evaluate
- ➖ = doesn't exist

### `x86_64-linux`

➖ → ✅ · 1 package
- `protoc-gen-buffa-packaging`

<small>[My Nixpkgs reviewing templates](https://gist.github.com/me-and/a936c8a1b6f515d0fa261383e8344538)</small>
