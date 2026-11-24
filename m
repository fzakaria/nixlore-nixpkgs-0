From: "fabianhjr" <fabianhjr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] krb5: 1.22.2 -> 1.22.3
Date: Tue, 24 Nov 2026 05:03:16 +0000
Message-ID: <586568.c7122580783@nixpkgs.nixlore.dev>
In-Reply-To: <586568@nixpkgs.nixlore.dev>
References: <586568@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586568#issuecomment-7122580783
X-GitHub-Login: fabianhjr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

All these CVEs are listed in the release:

    * Fix a logic error when checking PAC server checksums
       [CVE-2026-111423].

    * Check for unkeyed checksums when validating CAMMAC verifiers
       [CVE-2026-71199].

    * Fix a loophole in the KDC's client authdata filtering which could
       allow clients to include fake PAC and CAMMAC authdata values when
       requesting service tickets.  These fake values would be rejected by
       application servers, were it not for the two bugs noted above.

    * Check for the lockdown_keys attribute when processing password
       change protocol requests in kadmind [CVE-2026-107884].

    * In libgssrpc, when processing RPC messages using the RPCSEC_GSS
       flavor, use the verified service type included in the RPC request to
       determine how to unwrap arguments and wrap return values, instead of
       the unverified service type included during authentication
       [CVE-2026-118380].

    * In libgssrpc, disable the AUTH_GSSAPI server auth flavor unless the
       "GSSRPC_ALLOW_AUTH_GSSAPI" environment variable is set.  AUTH_GSSAPI
       is only needed for very old (pre-1.4) clients [CVE-2026-112322]
       [CVE-2026-112323].

    * Fix numerous null pointer deferences, read overruns, unbounded
       memory allocations, and memory leaks that could be used as denial of
       service attacks against the KDC, kadmind, application servers, or
       client programs [CVE-2026-40355] [CVE-2026-40356] [CVE-2026-71200]
       [CVE-2026-107364] [CVE-2026-107708] [CVE-2026-107778]
       [CVE-2026-112314] [CVE-2026-112315] [CVE-2026-112316]
       [CVE-2026-112317] [CVE-2026-112318] [CVE-2026-112319]
       [CVE-2026-112320] [CVE-2026-112321] [CVE-2026-112323]
       [CVE-2026-119079].
