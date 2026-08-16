From: "Moraxyc" <Moraxyc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] chatgpt: support linux
Date: Sun, 16 Aug 2026 14:35:47 +0000
Message-ID: <551713.c5307955067@nixpkgs.nixlore.dev>
In-Reply-To: <551713@nixpkgs.nixlore.dev>
References: <551713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551713#issuecomment-5307955067
X-GitHub-Login: Moraxyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

chatgpt may cause hangs on Intel i915, possibly related to this issue. https://github.com/NixOS/nixpkgs/issues/553285

```
[8月12 15:24] i915 0000:00:02.0: [drm] GPU HANG: ecode 12:1:85dffffb, in ChatGPT [1926154]
[  +0.000028] i915 0000:00:02.0: [drm] ChatGPT[1926154] context reset due to GPU hang
[  +7.815450] i915 0000:00:02.0: [drm] GPU HANG: ecode 12:1:85dffffb, in ChatGPT [1929137]
[  +0.000035] i915 0000:00:02.0: [drm] ChatGPT[1929137] context reset due to GPU hang
[  +8.550128] i915 0000:00:02.0: [drm] GPU HANG: ecode 12:1:85dffffb, in ChatGPT [1929285]
[  +0.000012] i915 0000:00:02.0: [drm] ChatGPT[1929285] context reset due to GPU hang
```
