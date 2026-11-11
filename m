From: "ungeskriptet" <ungeskriptet@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] traccar: 6.16.0 -> 6.17.0
Date: Wed, 11 Nov 2026 11:38:14 +0000
Message-ID: <586469.c6794790527@nixpkgs.nixlore.dev>
In-Reply-To: <586469@nixpkgs.nixlore.dev>
References: <586469@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586469#issuecomment-6794790527
X-GitHub-Login: ungeskriptet
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ## ❌ `nixpkgs-review` result
> 
> Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b235b9e`](https://github.com/Defelo/nixpkgs-review-gha/commit/b235b9e4da123d6dafc1fa91a2ff039ff900e49d))
> 
> Command: `nixpkgs-review pr 586469` Commit: [`1f9c8e4f124a2f7d6988624d5fe4a38ff7bd0e4b`](https://github.com/NixOS/nixpkgs/commit/1f9c8e4f124a2f7d6988624d5fe4a38ff7bd0e4b) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/1f9c8e4f124a2f7d6988624d5fe4a38ff7bd0e4b..pull/586469/head)) Merge: [`705a36f6b1827e40c13d0d7cf62d53d51cae3a31`](https://github.com/NixOS/nixpkgs/commit/705a36f6b1827e40c13d0d7cf62d53d51cae3a31)
> 
> Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/43008368375/attempts/1
> Download packages from cache:
> 
> 
> ### `x86_64-linux`
> ✅ 1 package built:
> 
> 
> ### `aarch64-linux`
> ✅ 1 package built:
> 
> 
> ### `aarch64-darwin` (sandbox = true)
> ❌ 1 package failed to build:

Hydra doesn't enable sandbox for darwin so this failure should be fine.
