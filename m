From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Update_Request:_thunderbird_153_=E2=86=92_154?=
Date: Sun, 23 Aug 2026 07:29:08 +0000
Message-ID: <555613.c5384842620@nixpkgs.nixlore.dev>
In-Reply-To: <555613@nixpkgs.nixlore.dev>
References: <555613@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/555613#issuecomment-5384842620
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

nss's `Success` enum clashes with
```
/nix/store/0hzdj9d1amf1ydaqpq8yax3fl02gig8r-xorgproto-2025.1/include/X11/X.h:350:21: note: expanded from macro 'Success'
  350 | #define Success            0    /* everything's okay */
```
