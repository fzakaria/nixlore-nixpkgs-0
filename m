From: "Daviey" <Daviey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xss-lock: fix build with CMake 3.31+
Date: Thu, 09 Oct 2025 15:01:16 +0000
Message-ID: <450329.c3386217763@nixpkgs.nixlore.dev>
In-Reply-To: <450329@nixpkgs.nixlore.dev>
References: <450329@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450329#issuecomment-3386217763
X-GitHub-Login: Daviey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks a ton for putting this together! I think this is a duplicate of https://github.com/NixOS/nixpkgs/pull/450286. For issues like this it tends to work out better if we upstream the fix and carry a patch in nixpkgs until it lands, because the upstream merge gives us a clear signal we can drop our delta. If we tweak the package expression directly, we lose that signal and risk carrying the change indefinitely. Much appreciated either way.
