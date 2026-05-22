From: "scottstephens" <scottstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.tpm2-pytss: fix build with cryptography 47
Date: Fri, 22 May 2026 14:36:29 +0000
Message-ID: <522374.c4519645902@nixpkgs.nixlore.dev>
In-Reply-To: <522374@nixpkgs.nixlore.dev>
References: <522374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522374#issuecomment-4519645902
X-GitHub-Login: scottstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I really don't think it got squashed.

Here's the [fetchpatch code](https://github.com/NixOS/nixpkgs/pull/522374/changes/c8765590554ab3f893c14eec12546abf86cbaa3e#diff-6a134f645c91a2bac93a7d80c08e9c0daae5c0d7196eb0b7b26deee79a08f640R51):
```
(fetchpatch {
      url = "https://github.com/tpm2-software/tpm2-pytss/commit/5d15cad4bde28902a4becb8e2a8e915aba8abbd0.patch";
```
And here's that commit sitting in master:
https://github.com/user-attachments/assets/5464c588-275a-4054-a962-108b66c7b5c5

Am I missing something?
