From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.opentelemetry-resourcedetector-gcp: build needs hatchling
Date: Mon, 19 Oct 2026 17:37:23 +0000
Message-ID: <576047.c6273351980@nixpkgs.nixlore.dev>
In-Reply-To: <576047@nixpkgs.nixlore.dev>
References: <576047@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576047#issuecomment-6273351980
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 576047 --checkout commit`
Commit: `c87046b928c89eb76ca98d016d5f0b978cd00e1d`

---
### `aarch64-darwin`

  ❌ 1 package failed to build:

- python313Packages.google-cloud-spanner

  ✅ 3 packages built:

- python314Packages.opentelemetry-resourcedetector-gcp
- python313Packages.opentelemetry-resourcedetector-gcp
- python314Packages.google-cloud-spanner

---

python313Packages.google-cloud-spanner
<pre>        ^^^^^^^^^^^^^^^^^^
    )
    ^
  File &quot;/nix/store/g5lr20l8mcvwx6v3q5fhn7b2mc1kbnll-python3.13-google-api-core-2.29.0/lib/python3.13/site-packages/google/api_core/gapic_v1/method.py&quot;, line 131, in __call__
    return wrapped_func(*args, **kwargs)
  File &quot;/nix/store/g5lr20l8mcvwx6v3q5fhn7b2mc1kbnll-python3.13-google-api-core-2.29.0/lib/python3.13/site-packages/google/api_core/timeout.py&quot;, line 130, in func_with_timeout
    return func(*args, **kwargs)
  File &quot;/nix/store/g5lr20l8mcvwx6v3q5fhn7b2mc1kbnll-python3.13-google-api-core-2.29.0/lib/python3.13/site-packages/google/api_core/grpc_helpers.py&quot;, line 77, in error_remapped_callable
    raise exceptions.from_grpc_error(exc) from exc
google.api_core.exceptions.Unauthenticated: 401 Request is missing required authentication credential. Expected OAuth 2 access token, login cookie or other valid authentication credential. See https://developers.google.com/identity/sign-in/web/devconsole-project. [reason: &quot;CREDENTIALS_MISSING&quot;
domain: &quot;googleapis.com&quot;
metadata {
  key: &quot;service&quot;
  value: &quot;monitoring.googleapis.com&quot;
}
metadata {
  key: &quot;method&quot;
  value: &quot;google.monitoring.v3.MetricService.CreateServiceTimeSeries&quot;
}
]</pre>
