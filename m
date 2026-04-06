From: "numinit" <numinit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cryptsetup: 2.8.4 -> 2.8.6
Date: Mon, 06 Apr 2026 00:33:17 +0000
Message-ID: <506177.c4189819594@nixpkgs.nixlore.dev>
In-Reply-To: <506177@nixpkgs.nixlore.dev>
References: <506177@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506177#issuecomment-4189819594
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
  With a specially crafted image, it is possible to cause a crash during the loading
  of the FileVault-compatible disk encryption format. It is caused by the metadata block size
  not being fully validated during the crypt_load() API call.
```

Marking for backport, fix looks fine.
