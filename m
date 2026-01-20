From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Sandbox escape in n8n Python task runner allows for arbitrary code execution on the underlying host.
Date: Tue, 20 Jan 2026 20:04:29 +0000
Message-ID: <482040.c3774710038@nixpkgs.nixlore.dev>
In-Reply-To: <482040@nixpkgs.nixlore.dev>
References: <482040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/482040#issuecomment-3774710038
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is only an issue on stable, as unstable is on n8n v2 where this is fixed.
Note: this was mentioned in https://github.com/NixOS/nixpkgs/pull/477422#issuecomment-3728311409.

I'll probably set `N8N_RUNNERS_ENABLED = true` and `N8N_NATIVE_PYTHON_RUNNER = true` as suggested in https://github.com/n8n-io/n8n/security/advisories/GHSA-62r4-hw23-cc8v.

We should be clear from the rest of n8n CVEs on both unstable and stable.
