From: "LunNova" <LunNova@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.rapidocr-onnxruntime: fix aarch64-linux build
Date: Sun, 09 Nov 2025 19:38:06 +0000
Message-ID: <458575.r3440306071@nixpkgs.nixlore.dev>
In-Reply-To: <458575@nixpkgs.nixlore.dev>
References: <458575@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458575#pullrequestreview-3440306071
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I'm not in a position to test on aarch64-linux right now, diff seems reasonable as a minimal backport of the logging fix, could add a TODO to drop it after the version bump.

Would it be worth unconditionally applying the change so we can't forget to drop the patch? It shouldn't break anything for x86_64 and that'd help ensure it's caught.

Reviewed-by: LunNova <LunNova@users.noreply.github.com>
