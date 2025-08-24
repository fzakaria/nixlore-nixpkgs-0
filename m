From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mnemosyne: use pyproject = true, clean up, fix locales
Date: Sun, 24 Aug 2025 04:19:04 +0000
Message-ID: <426440.c3217752122@nixpkgs.nixlore.dev>
In-Reply-To: <426440@nixpkgs.nixlore.dev>
References: <426440@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426440#issuecomment-3217752122
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@TomaSajt I have some issue with mixed qt libs 
```
setHighDpiScaleFactorRoundingPolicy must be called before creating the QGuiApplication instance
Cannot mix incompatible Qt library (6.9.0) with this library (6.9.1)
Aborted                    (core dumped) mnemosyne
```
