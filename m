From: "Zaczero" <Zaczero@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] 2048-qt: init at 0.1.6
Date: Sat, 27 Sep 2025 16:01:58 +0000
Message-ID: <446127.c3341881619@nixpkgs.nixlore.dev>
In-Reply-To: <446127@nixpkgs.nixlore.dev>
References: <446127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446127#issuecomment-3341881619
X-GitHub-Login: Zaczero
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ## `nixpkgs-review` result
> Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha?rgh-link-date=2025-09-27T15%3A12%3A38Z)
> 
> Command: `nixpkgs-review pr 446127` Commit: [`d4775bb8c408f2716c606861a41a6bca8e9371ad`](https://github.com/NixOS/nixpkgs/commit/d4775bb8c408f2716c606861a41a6bca8e9371ad) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/d4775bb8c408f2716c606861a41a6bca8e9371ad..pull/446127/head)) Merge: [`0de0597fd13f7700310aa15a3898a7bdb14ede2c`](https://github.com/NixOS/nixpkgs/commit/0de0597fd13f7700310aa15a3898a7bdb14ede2c)
> 
> Logs: [qweered/nixpkgs-review-gha/actions/runs/18061381011](https://github.com/qweered/nixpkgs-review-gha/actions/runs/18061381011)
> 
> ### `x86_64-linux`
> ✅ 1 package built:
> * _2048-qt
> 
> ### `aarch64-linux`
> ✅ 1 package built:
> * _2048-qt
> 
> ### `x86_64-darwin` (sandbox = true)
> ❌ 1 package failed to build:
> * _2048-qt
> 
> ### `aarch64-darwin` (sandbox = true)
> ❌ 1 package failed to build:

Idk if it's something I can fix, I have no experience with the darwin sandboxing:

```log
error: derivation '/nix/store/93k5ild5g69n3qd4cl5flq0xxjxhmwki-2048-qt-0.1.6.drv' specifies a sandbox profile, but this is only allowed when 'sandbox' is 'relaxed'
```
