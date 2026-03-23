From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] build-support/trivial-builders: use structuredAttrs instead of passAsFile
Date: Mon, 23 Mar 2026 13:28:32 +0000
Message-ID: <498935.c4110607223@nixpkgs.nixlore.dev>
In-Reply-To: <498935@nixpkgs.nixlore.dev>
References: <498935@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498935#issuecomment-4110607223
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Did the full split - the `__structuredAttrs = false;` is not ideal, but we also have it for `makeSetupHook` in the same file.
