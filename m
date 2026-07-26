From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.gguf: add pyprojectVersionPatchHook
Date: Sun, 26 Jul 2026 23:09:25 +0000
Message-ID: <545442.c5085840412@nixpkgs.nixlore.dev>
In-Reply-To: <545442@nixpkgs.nixlore.dev>
References: <545442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545442#issuecomment-5085840412
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> But do you specifically mean that you'd suggest that I collapse ❌ and 🚫 into just ❌?

I would collapse them on the left-hand side, but you might add a category just for the dependencies:

> ⏩ 3 packages marked as broken and skipped:
> 🚫 3 dependencies failed to build:
> ❌ 1 package failed to build:
>   exo (python3Packages.foo) <-- if a dependency fails
> ✅ 4 packages built:

Making a minor design change from nixpkgs-review and preserving the ability to scan quickly would help uptake.
