From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvmPackages.llvm: propagate `libxml2`
Date: Sun, 10 Aug 2025 08:39:34 +0000
Message-ID: <431240.c3172473004@nixpkgs.nixlore.dev>
In-Reply-To: <431240@nixpkgs.nixlore.dev>
References: <431240@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431240#issuecomment-3172473004
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm. Okay there’s actually additional context here in that `ld64` is linking against the static LLVM libraries. But I’m not sure exactly what changed in 21.
