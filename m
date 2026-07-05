From: "SandaruKasa" <SandaruKasa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] d2: add `withImageSupport` guard to allow closure size reduction
Date: Sun, 05 Jul 2026 23:32:04 +0000
Message-ID: <538666.rc3525824627@nixpkgs.nixlore.dev>
In-Reply-To: <538666.patch.33aea887d585@nixpkgs.nixlore.dev>
References: <538666@nixpkgs.nixlore.dev> <538666.patch.33aea887d585@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538666#discussion_r3525824627
X-GitHub-Login: SandaruKasa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/d2/d2/package.nix b/pkgs/by-name/d2/d2/package.nix

```suggestion
  + lib.optionalString withImageSupport ''
```
