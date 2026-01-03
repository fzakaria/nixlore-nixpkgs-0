From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] qoi: 0-unstable-2023-08-10 -> 0-unstable-2025-11-13, modernize
Date: Sat, 03 Jan 2026 15:25:41 +0000
Message-ID: <476559.c3707130914@nixpkgs.nixlore.dev>
In-Reply-To: <476559@nixpkgs.nixlore.dev>
References: <476559@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476559#issuecomment-3707130914
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
          decode ms   encode ms   decode mpps   encode mpps   size kb    rate
libpng:         2.0        14.1        217.22         31.34        38    2.3%
stbi:           1.4        23.0        315.49         19.20        53    3.1%
qoi:            0.4         0.9        997.73        481.98        58    3.4%
```
Qoi is crazy
