From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python3Packages.kaleido: 0.2.1 -> 1.1.0
Date: Mon, 27 Oct 2025 06:50:43 +0000
Message-ID: <455432.c3449763702@nixpkgs.nixlore.dev>
In-Reply-To: <455432@nixpkgs.nixlore.dev>
References: <455432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455432#issuecomment-3449763702
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's quite possible that qtwebengine will just work out of the box. I'll do some testing.

EDIT: Never mind, it's not a standalone browser. I don't think it will work.

EDIT 2: The `google-chrome` binary seems to have `aarch64-darwin` support though, I might have to target that for darwin (to be fair, it's what upstream uses).

EDIT 3: It seems like there's a "chrome for testing" (as in, unit testing, not beta testing) variant that is still being built for x86 darwin. This seems like what we want to target: https://googlechromelabs.github.io/chrome-for-testing/#stable

> Chrome for Testing is a dedicated flavor of Chrome targeting the testing use case, without auto-update, integrated into the Chrome release process, made available for every Chrome release across all channels (Stable/Beta/Dev/Canary).
> 
> -- https://www.chromium.org/getting-involved/download-chromium/#chrome-for-testing
