From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-26.05] anydesk: update source hashes for re-uploaded 8.1.0 tarballs
Date: Mon, 09 Nov 2026 01:34:00 +0000
Message-ID: <585213.c6730135812@nixpkgs.nixlore.dev>
In-Reply-To: <585213@nixpkgs.nixlore.dev>
References: <585213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585213#issuecomment-6730135812
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`56d60b8`](https://github.com/Defelo/nixpkgs-review-gha/commit/56d60b811158e3222c0a234ea84bc671fe3ad56c))

Command: `nixpkgs-review pr 585213`
Commit: [`78e10643cfee22e5092ba892cba1cdb3d0a57748`](https://github.com/NixOS/nixpkgs/commit/78e10643cfee22e5092ba892cba1cdb3d0a57748) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/78e10643cfee22e5092ba892cba1cdb3d0a57748..pull/585213/head))
Merge: [`a37762e6cbed35248e9ff147ed8af25ca97c353d`](https://github.com/NixOS/nixpkgs/commit/a37762e6cbed35248e9ff147ed8af25ca97c353d)

Triggered by @herbetom (15121114)
Logs: https://github.com/herbetom/nixpkgs-review-gha/actions/runs/42545774179/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.tomhe.de/tom-public' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    tom-public:Jbm18H3SRoO3Ymq+zQCcKDvPGT5UtL2VBEGKMyJq1xQ=
  ' \
  /nix/store/s8pls12549cwqg30z8gjdqhdd4iwv0jc-anydesk-8.1.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.tomhe.de/tom-public' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    tom-public:Jbm18H3SRoO3Ymq+zQCcKDvPGT5UtL2VBEGKMyJq1xQ=
  ' \
  /nix/store/hrb19c312jrbmp0j2addl618w8avjd03-anydesk-8.1.0
```
---
### `x86_64-linux`
:white_check_mark: 1 package built:

- anydesk

---
### `aarch64-linux`
:white_check_mark: 1 package built:

- anydesk

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin`
:white_check_mark: *No rebuilds*
