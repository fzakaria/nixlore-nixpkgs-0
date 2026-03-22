From: "LunNova" <LunNova@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.amd-aiter: init at 0.1.11-post1
Date: Sun, 22 Mar 2026 17:22:34 +0000
Message-ID: <499014.c4106632266@nixpkgs.nixlore.dev>
In-Reply-To: <499014@nixpkgs.nixlore.dev>
References: <499014@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499014#issuecomment-4106632266
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't have a good solution yet for needing a pile of env vars set to get it to work at runtime. Would be a good case for a wrapper if this were a leaf package but not helpful for deps like vLLM.

Some patching to hardcode an include path is probably needed, but not sure about what approach would be upstreamable to rocm/aiter.
