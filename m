From: "Videl" <Videl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] beads: 0.42.0 -> 1.0.0
Date: Mon, 23 Mar 2026 14:00:03 +0000
Message-ID: <498876.c4110836180@nixpkgs.nixlore.dev>
In-Reply-To: <498876@nixpkgs.nixlore.dev>
References: <498876@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498876#issuecomment-4110836180
X-GitHub-Login: Videl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems that `TestLinearClientFetchIssues` is blocking the tests on Darwin:
- https://github.com/Videl/nixpkgs-review-gha/actions/runs/23440175194/job/68188652206
- https://github.com/Videl/nixpkgs-review-gha/actions/runs/23440175194/job/68188652176

```
panic: httptest: failed to listen on a port: listen tcp6 [::1]:0: bind: operation not permitted
```

Maybe the Github Action runner can't open a port, not sure if it's a real error
