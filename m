From: "ddogfoodd" <ddogfoodd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] readest: 0.9.98 -> 0.9.99
Date: Sat, 07 Feb 2026 21:17:52 +0000
Message-ID: <488012.r3767939442@nixpkgs.nixlore.dev>
In-Reply-To: <488012@nixpkgs.nixlore.dev>
References: <488012@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488012#pullrequestreview-3767939442
X-GitHub-Login: ddogfoodd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I wasn't able to build it with nixpkgs-review

```
error: builder for '/nix/store/i5j9wfdzgxqxmbmq7api2bjzfgv8kja3-readest-0.9.99-vendor-staging.drv' failed with exit code 1;
       last 7 log lines:
       > Running phase: unpackPhase
       > unpacking source archive /nix/store/1jbrrdd6d4w5r5zh33829j5hk5rfgmv9-source
       > source root is source/apps/readest-app
       > chmod: changing permissions of './etc': Operation not permitted
       > chmod: changing permissions of './etc/ssl': Operation not permitted
       > chmod: changing permissions of './etc/ssl/certs': Operation not permitted
       > chmod: changing permissions of './etc/ssl/certs/ca-certificates.crt': Operation not permitted
```

Am I missing something?
