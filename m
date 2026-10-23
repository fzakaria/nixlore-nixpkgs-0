From: "sempiternal-aurora" <sempiternal-aurora@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: isabelle
Date: Fri, 23 Oct 2026 14:00:14 +0000
Message-ID: <577820.c6366642719@nixpkgs.nixlore.dev>
In-Reply-To: <577820@nixpkgs.nixlore.dev>
References: <577820@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/577820#issuecomment-6366642719
X-GitHub-Login: sempiternal-aurora
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, for some reason I missed this ping. Have you installed Rosetta after updating to macOS 27? The version of Z3 isabelle bundles only builds for x86_64, and so needs rosetta to run. Part of the refactor of isabelle I wrote changes it so we only run the tests on x86_64 systems, which is the only use of z3 in the build, and thus will fix aarch64 support. #567461 has this and other fixes. Can split out that z3 patvh after the weekend
