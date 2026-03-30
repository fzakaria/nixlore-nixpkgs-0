From: "artur-sannikov" <artur-sannikov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] compress-pptx: init at 1.3.1
Date: Mon, 30 Mar 2026 19:04:09 +0000
Message-ID: <496652.c4157453238@nixpkgs.nixlore.dev>
In-Reply-To: <496652@nixpkgs.nixlore.dev>
References: <496652@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496652#issuecomment-4157453238
X-GitHub-Login: artur-sannikov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The new version is released now with the fix for `uv-build` now: https://github.com/slhck/compress-pptx/releases/tag/v1.3.1

The package does not include `--version` command, so ` versionCheckHook` will fail, but now it should also run all tests with `imagemagick`.
