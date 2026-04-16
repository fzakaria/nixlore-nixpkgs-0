From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libmpc: 1.3.1 -> 1.4.0
Date: Thu, 16 Apr 2026 07:56:21 +0000
Message-ID: <504502.c4258322968@nixpkgs.nixlore.dev>
In-Reply-To: <504502@nixpkgs.nixlore.dev>
References: <504502@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504502#issuecomment-4258322968
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I wonder why, but the GNOME calculator now tells me that

```
*FAIL: 'Sqrt (-1)' -> '−i', expected 'i'
*FAIL: '(−1)^(1/2)' -> '−i', expected 'i'
*FAIL: '√−1' -> '−i', expected 'i'
*FAIL: '(−1)^0.5' -> '−i', expected 'i'
*FAIL: '√−4' -> '−2i', expected '2i'
```
