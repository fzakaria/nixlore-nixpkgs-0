From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] oathkeeper: run upstream test suite
Date: Sun, 28 Jun 2026 16:20:25 +0000
Message-ID: <502030.rc3488172846@nixpkgs.nixlore.dev>
In-Reply-To: <502030.patch.b1a966691db9@nixpkgs.nixlore.dev>
References: <502030@nixpkgs.nixlore.dev> <502030.patch.b1a966691db9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502030#discussion_r3488172846
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/oa/oathkeeper/package.nix b/pkgs/by-name/oa/oathkeeper/package.nix
> @@ -1,49 +1,112 @@
> [...]
> +  checkFlags =
> +    let
> +      skippedTests = [
> +        # flaky test, if system under high load the underlying server may be unavailable
> +        # --- FAIL: TestAuthenticatorOAuth2Introspection (3.70s)
> +        #     --- FAIL: TestAuthenticatorOAuth2Introspection/method=authenticate-with-cache (3.42s)
> +        #         --- FAIL: TestAuthenticatorOAuth2Introspection/method=authenticate-with-cache/case=with_a_scope_scope_strategy (3.32s)
> +        #             --- FAIL: TestAuthenticatorOAuth2Introspection/method=authenticate-with-cache/case=with_a_scope_scope_strategy/case=request_succeeds_and_uses_the_cache (0.00s)

```suggestion
```
