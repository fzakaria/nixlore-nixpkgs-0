From: "ccicnce113424" <ccicnce113424@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kmscon: 9.3.2 -> 9.3.3
Date: Thu, 26 Mar 2026 18:24:17 +0000
Message-ID: <503780.c4137252797@nixpkgs.nixlore.dev>
In-Reply-To: <503780@nixpkgs.nixlore.dev>
References: <503780@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503780#issuecomment-4137252797
X-GitHub-Login: ccicnce113424
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tested with the configuration `font-engine=freetype`; it looks good. The logs show that the freetype font engine is operational:
`kmscon[2583]: [0000.589033] NOTICE: terminal: Display [DP] with backend [drm3d] text renderer [gltex] font engine [freetype]`
