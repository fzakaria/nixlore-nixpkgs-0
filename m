From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.opentelemetry-resourcedetector-gcp: build needs hatchling
Date: Mon, 19 Oct 2026 17:36:12 +0000
Message-ID: <576047.c6273327786@nixpkgs.nixlore.dev>
In-Reply-To: <576047@nixpkgs.nixlore.dev>
References: <576047@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576047#issuecomment-6273327786
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 576047`
Commit: `c87046b928c89eb76ca98d016d5f0b978cd00e1d`

---
### `x86_64-linux`

  ❌ 1 package failed to build:

- python313Packages.google-cloud-spanner

  ✅ 3 packages built:

- python314Packages.opentelemetry-resourcedetector-gcp
- python313Packages.opentelemetry-resourcedetector-gcp
- python314Packages.google-cloud-spanner

---

python313Packages.google-cloud-spanner
<pre>        ^^^^^^^^^^^^^^^^
    )
    ^
  File &quot;/nix/store/cd2nqzgkiddqsrmbqm7k7dcqfl02i175-python3.13-google-cloud-monitoring-2.31.0/lib/python3.13/site-packages/google/cloud/monitoring_v3/services/metric_service/client.py&quot;, line 1937, in create_service_time_series
    rpc(
    ~~~^
        request,
        ^^^^^^^^
    ...&lt;2 lines&gt;...
        metadata=metadata,
        ^^^^^^^^^^^^^^^^^^
    )
    ^
  File &quot;/nix/store/fli0qc7szkwbdr6q7r5nd9lsgxjchngl-python3.13-google-api-core-2.29.0/lib/python3.13/site-packages/google/api_core/gapic_v1/method.py&quot;, line 131, in __call__
    return wrapped_func(*args, **kwargs)
  File &quot;/nix/store/fli0qc7szkwbdr6q7r5nd9lsgxjchngl-python3.13-google-api-core-2.29.0/lib/python3.13/site-packages/google/api_core/timeout.py&quot;, line 130, in func_with_timeout
    return func(*args, **kwargs)
  File &quot;/nix/store/fli0qc7szkwbdr6q7r5nd9lsgxjchngl-python3.13-google-api-core-2.29.0/lib/python3.13/site-packages/google/api_core/grpc_helpers.py&quot;, line 77, in error_remapped_callable
    raise exceptions.from_grpc_error(exc) from exc
google.api_core.exceptions.ServiceUnavailable: 503 errors resolving monitoring.googleapis.com: [field:hostname lookup error:address lookup failed for monitoring.googleapis.com: Could not contact DNS servers]</pre>
