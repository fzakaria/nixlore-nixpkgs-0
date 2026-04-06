From: "CertainLach" <CertainLach@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.amd-aiter: init at 0.1.11-post1
Date: Mon, 06 Apr 2026 21:32:05 +0000
Message-ID: <499014.c4195125391@nixpkgs.nixlore.dev>
In-Reply-To: <499014@nixpkgs.nixlore.dev>
References: <499014@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499014#issuecomment-4195125391
X-GitHub-Login: CertainLach
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For runtime include path we could expose passthru value which can be used in `makeWrapperArgs` in vllm, but yeah, it isn't right for permanent solution, and only helps for the cases when vllm is used directly, and not as a normal python dependency.
