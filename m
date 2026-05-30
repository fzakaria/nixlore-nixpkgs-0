From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: tracking: migrate renderdoc from PCRE to PCRE2
Date: Sat, 30 May 2026 12:50:14 +0000
Message-ID: <525939.c4582870669@nixpkgs.nixlore.dev>
In-Reply-To: <525939@nixpkgs.nixlore.dev>
References: <525939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/525939#issuecomment-4582870669
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

currently exploring

```patch
    (lib.cmakeBool "QRENDERDOC_ENABLE_PYSIDE2" false)
```
