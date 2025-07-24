From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] omnisharp-roslyn: 1.39.14 -> 1.39.13
Date: Thu, 24 Jul 2025 18:43:53 +0000
Message-ID: <427873.c3114485069@nixpkgs.nixlore.dev>
In-Reply-To: <427873@nixpkgs.nixlore.dev>
References: <427873@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427873#issuecomment-3114485069
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Let's downgrade instead of upgrading to [v1.39.14-beta.9](https://github.com/OmniSharp/omnisharp-roslyn/releases/tag/v1.39.14-beta.9) due to it being beta

Yeah, agreed.  I just checked and the cached source for .14 matches this exactly:
```
commit 5aef90f764d30f40c32a64658cab0e2c9515bf53 (HEAD -> master, upstream/master, upstream/HEAD)
Merge: 20bac99d fe40cabb
Author: Joey Robichaud <jorobich@microsoft.com>
Date:   Wed Apr 30 15:57:12 2025 -0700

    Add `--locale` commandline option (#2670)
```
So my guess is it was just tagged prematurely.
