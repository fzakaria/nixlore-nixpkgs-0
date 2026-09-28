From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gst_all_1.gst-plugins-good: drop aalib dependency
Date: Mon, 28 Sep 2026 11:35:24 +0000
Message-ID: <567828.r5337980682@nixpkgs.nixlore.dev>
In-Reply-To: <567828@nixpkgs.nixlore.dev>
References: <567828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567828#pullrequestreview-5337980682
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

```
Has header "aalib.h" : NO

ext/aalib/meson.build:30:4: ERROR: Problem encountered: aalib plugin enabled, but aalib.h not found
```
need to disable the meson flag too.
