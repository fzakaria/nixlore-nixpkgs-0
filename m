From: "eveeifyeve" <eveeifyeve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: MinGW cross-compiler with useLLVM = true
Date: Fri, 03 Apr 2026 18:01:52 +0000
Message-ID: <506348.c4184555722@nixpkgs.nixlore.dev>
In-Reply-To: <506348@nixpkgs.nixlore.dev>
References: <506348@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/506348#issuecomment-4184555722
X-GitHub-Login: eveeifyeve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

From further research it's not added to stdenv by default. However from looking at the rest of packing ecosystem, It's added as a buildInput.
