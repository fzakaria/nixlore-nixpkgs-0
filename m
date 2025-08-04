From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.sipsimple: init at 5.3.3.2
Date: Mon, 04 Aug 2025 04:17:34 +0000
Message-ID: <428896.c3149074434@nixpkgs.nixlore.dev>
In-Reply-To: <428896@nixpkgs.nixlore.dev>
References: <428896@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428896#issuecomment-3149074434
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

or just add a platform-specific dependency, if it's packaged in Nixpkgs
```log
2025-08-03T16:49:27.0089876Z python3.12-python3-sipsimple> ../../webrtc/src/webrtc//modules/audio_processing/aec/aec_core_sse2.c:15:10: fatal error: emmintrin.h: No such file or directory
2025-08-03T16:49:27.0090017Z python3.12-python3-sipsimple>    15 | #include <emmintrin.h>
2025-08-03T16:49:27.0090148Z python3.12-python3-sipsimple>       |          ^~~~~~~~~~~~~
2025-08-03T16:49:27.0090267Z python3.12-python3-sipsimple> compilation terminated.
```
