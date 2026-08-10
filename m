From: "hatch01" <hatch01@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] sparrow: 2.4.2 -> 2.5.3, fix native library loading, fix cross compilation
Date: Mon, 10 Aug 2026 03:34:02 +0000
Message-ID: <549066.c5235572338@nixpkgs.nixlore.dev>
In-Reply-To: <549066@nixpkgs.nixlore.dev>
References: <549066@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549066#issuecomment-5235572338
X-GitHub-Login: hatch01
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Thanks for fixing the native loading issues found in #524622. I tested this build and QR/camera loading still fails: libzbar.so and libopenpnp-capture.so are expected under /native/linux/x64/ module resources, so LD_LIBRARY_PATH isn’t enough.

@humem thanks for the report; it was fixed in the last force push. Can you please confirm it works as expected (my PC doesn't have a camera ^^)
