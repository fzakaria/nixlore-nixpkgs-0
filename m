From: "kleinbem" <kleinbem@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] block-catch: init at 0.5.1
Date: Sat, 21 Nov 2026 22:37:26 +0000
Message-ID: <580909.c7070311103@nixpkgs.nixlore.dev>
In-Reply-To: <580909@nixpkgs.nixlore.dev>
References: <580909@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580909#issuecomment-7070311103
X-GitHub-Login: kleinbem
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Applied your `open-apple-macros` and `preCheck` suggestions and dropped the `#Preview` `postPatch`. I couldn't test the Darwin build locally on Linux and my `nixpkgs-review-gha` run timed out at 6 hours compiling `swiftc` from source, so this is eval-checked only.
