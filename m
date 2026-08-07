From: "Moraxyc" <Moraxyc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] alist: 3.57.0 -> 3.63.0
Date: Fri, 07 Aug 2026 08:41:32 +0000
Message-ID: <550090.rc3734533403@nixpkgs.nixlore.dev>
In-Reply-To: <550090.patch.f78f107cf9e4@nixpkgs.nixlore.dev>
References: <550090@nixpkgs.nixlore.dev> <550090.patch.f78f107cf9e4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550090#discussion_r3734533403
X-GitHub-Login: Moraxyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/al/alist/package.nix b/pkgs/by-name/al/alist/package.nix

To avoid `panic: httptest: failed to listen on a port: listen tcp6 [::1]:0: bind: operation not permitted [recovered, repanicked]` on darwin.
```suggestion
  __darwinAllowLocalNetworking = true;

```
