From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openscad: don't use `versionCheckHook` on darwin
Date: Tue, 17 Mar 2026 08:33:16 +0000
Message-ID: <500296.c4073224668@nixpkgs.nixlore.dev>
In-Reply-To: <500296@nixpkgs.nixlore.dev>
References: <500296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500296#issuecomment-4073224668
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Maybe the condition should be not-on-Darwin rather than on Linux? I think if we get the build working on NetBSD, it will be an independent question from macOS whether the sandbox breaks the check there.
