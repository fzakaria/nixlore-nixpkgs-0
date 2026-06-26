From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] {stdenv,darwin.*,apple-sdk,ld64}: drop `x86_64-darwin` support
Date: Fri, 26 Jun 2026 11:08:16 +0000
Message-ID: <535508.rc3480978333@nixpkgs.nixlore.dev>
In-Reply-To: <535508.rc3480816800@nixpkgs.nixlore.dev>
References: <535508@nixpkgs.nixlore.dev> <535508.rc3480816800@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535508#discussion_r3480978333
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ap/apple-sdk/metadata/disallowed-packages.json b/pkgs/by-name/ap/apple-sdk/metadata/disallowed-packages.json
> @@ -36,12 +36,6 @@
>        "system/libcorecrypto*"
>      ]
>    },
> -  {
> -    "package": "Csu",

I assume not. Isn't that why you had to package it in the first place?
