From: "fractuscontext" <fractuscontext@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fex-dlls: init at 2612
Date: Thu, 10 Dec 2026 15:55:51 +0000
Message-ID: <596488.c7591886923@nixpkgs.nixlore.dev>
In-Reply-To: <596488@nixpkgs.nixlore.dev>
References: <596488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596488#issuecomment-7591886923
X-GitHub-Login: fractuscontext
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261210155551.xJZVB52kl_8U9tvyyiQfrHo7uvqgF_U2nRb5Ruc2B7k@z>

> `aarch64-w64-mingw32-ld: error: undefined symbol: __declspec(dllimport) _isxdigit_l`

I have a rough guess for this: There were 4 patches in Fex 2611.1 to solve CPU bugs and they were upstreamed to Fex 2612 so I dropped them, not sure this caused the problem. Technically rebuilding 2612 would fix every problem
