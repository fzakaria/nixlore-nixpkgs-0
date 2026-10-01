From: "c2fc2f" <c2fc2f@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] rayburst: init at 4.0.1, drop motrix-next
Date: Thu, 01 Oct 2026 08:37:51 +0000
Message-ID: <566586.c5927825989@nixpkgs.nixlore.dev>
In-Reply-To: <566586@nixpkgs.nixlore.dev>
References: <566586@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566586#issuecomment-5927825989
X-GitHub-Login: c2fc2f
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ## ❌ `nixpkgs-review` result
> 
> Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`05be241`](https://github.com/Defelo/nixpkgs-review-gha/commit/05be2410ba6775b612fe733127703ec71b3b3425))
> 
> Command: `nixpkgs-review pr 566586` Commit: [`6e4ae52344a3dc3709c96b6f889c908ddfd5efab`](https://github.com/NixOS/nixpkgs/commit/6e4ae52344a3dc3709c96b6f889c908ddfd5efab) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/6e4ae52344a3dc3709c96b6f889c908ddfd5efab..pull/566586/head)) Merge: [`d2053779e5a3020291e06340ee8972cbc9dac7eb`](https://github.com/NixOS/nixpkgs/commit/d2053779e5a3020291e06340ee8972cbc9dac7eb)
> 
> Logs: https://github.com/ccicnce113424/nixpkgs-review-gha/actions/runs/36035368762/attempts/1
> ### `x86_64-linux`
> ⏩ 1 package present in ofBorgs evaluation, but not found in the checkout:
> 
> 
> ✅ 1 package built:
> 
> 
> ### `aarch64-linux`
> ⏩ 1 package present in ofBorgs evaluation, but not found in the checkout:
> 
> 
> ✅ 1 package built:
> 
> 
> ### `aarch64-darwin` (sandbox = relaxed)
> ⏩ 1 package present in ofBorgs evaluation, but not found in the checkout:
> 
> 
> ❌ 1 package failed to build:
> 
>     * rayburst

Missing `actool` in Darwin

https://github.com/AnInsomniacy/rayburst/blob/31d164a9c6f78b72e853b7a4ff4cc9e044cfad0c/docs/BRAND.md?plain=1#L10
