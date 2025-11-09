From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] uutils-coreutils: 0.3.0 -> 0.4.0
Date: Sun, 09 Nov 2025 23:32:26 +0000
Message-ID: <460183.c3508945717@nixpkgs.nixlore.dev>
In-Reply-To: <460183@nixpkgs.nixlore.dev>
References: <460183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460183#issuecomment-3508945717
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failing on `aarch64-linux`:
```
error: linker `aarch64-linux-gnu-gcc` not found
  |
  = note: No such file or directory (os error 2)

error: could not compile `icu_locale_data` (build script) due to 1 previous error
```
