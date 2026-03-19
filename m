From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wpewebkit: init at 2.50.6
Date: Thu, 19 Mar 2026 16:12:16 +0000
Message-ID: <495988.r3976231299@nixpkgs.nixlore.dev>
In-Reply-To: <495988@nixpkgs.nixlore.dev>
References: <495988@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495988#pullrequestreview-3976231299
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

This does not build at the current stage:
```
-- Could NOT find EXPAT (missing: EXPAT_LIBRARY EXPAT_INCLUDE_DIR) 
CMake Error at Source/ThirdParty/skia/CMakeLists.txt:877 (message):
  Expat is required by USE_SKIA_OPENTYPE_SVG
```
