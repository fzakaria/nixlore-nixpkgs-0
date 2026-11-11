From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] makeScriptWriter: use structuredAttrs instead of passAsFile, enable strictDeps
Date: Wed, 11 Nov 2026 05:55:09 +0000
Message-ID: <498938.c6788303981@nixpkgs.nixlore.dev>
In-Reply-To: <498938@nixpkgs.nixlore.dev>
References: <498938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498938#issuecomment-6788303981
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've added two `makeScriptWriter` tests to the test suite here https://github.com/NixOS/nixpkgs/pull/586554 and am currently building it after rebasing on this PR (and then onto master). I'm currently compiling GHC and its 1am, so I will sleep, but I'll update in the morning. Hopefully we can move this thing along :)

EDIT: it passed! also rebuilt the world and built packages that use `makeScriptWriter` at least transitively

https://github.com/user-attachments/assets/e5bf054f-6035-4fea-809d-e7bfa9fc6927
