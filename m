From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] oathkeeper: run upstream test suite
Date: Sun, 28 Jun 2026 16:20:44 +0000
Message-ID: <502030.rc3488173232@nixpkgs.nixlore.dev>
In-Reply-To: <502030.patch.b1a966691db9@nixpkgs.nixlore.dev>
References: <502030@nixpkgs.nixlore.dev> <502030.patch.b1a966691db9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502030#discussion_r3488173232
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/oa/oathkeeper/package.nix b/pkgs/by-name/oa/oathkeeper/package.nix
> @@ -1,49 +1,112 @@
> [...]
> +        # --- FAIL: TestClientCredentialsCache (0.18s)
> +        #     --- FAIL: TestClientCredentialsCache/method=tokenToCache (0.13s)
> +        #         --- FAIL: TestClientCredentialsCache/method=tokenToCache/case=cache_value (0.01s)
> +        #             authenticator_oauth2_client_credentials_cache_test.go:62:
> +        #                     Error:          Expected value not to be nil.
> +        #         --- FAIL: TestClientCredentialsCache/method=tokenToCache/case=cached_invalid_json_value_should_not_working (0.01s)
> +        #             authenticator_oauth2_client_credentials_cache_test.go:77:
> +        #                     Error:          Expected nil, but got: &oauth2.Token{AccessToken:"some-token", TokenType:"Bearer", RefreshToken:"", Expiry:time.Date(2026, time.June, 24, 22, 41, 47, 887223251, time.UTC), ExpiresIn:0, raw:interface {}(nil), expiryDelta:0}

Than please make it conditional on that. Also the long comment can go.
