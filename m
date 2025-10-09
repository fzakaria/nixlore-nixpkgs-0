From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.docling-core: 2.48.2 -> 2.48.4
Date: Thu, 09 Oct 2025 22:40:38 +0000
Message-ID: <448942.c3387700685@nixpkgs.nixlore.dev>
In-Reply-To: <448942@nixpkgs.nixlore.dev>
References: <448942@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448942#issuecomment-3387700685
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Me neither, it's very weird. It fails in some JSON parsing code. Maybe we should just report it upstream. Open an issue on their repo if you have the time.

Yeah, it's failing in `nlohhman_json` which builds and runs fine by itself and in many other packages. So it's probably 1) compiler settings, 2) one of the prior #includes, or 3) GCC 14.
