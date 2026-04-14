From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mavproxy: Fix usage
Date: Tue, 14 Apr 2026 19:11:02 +0000
Message-ID: <509509.r4108489666@nixpkgs.nixlore.dev>
In-Reply-To: <509509@nixpkgs.nixlore.dev>
References: <509509@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509509#pullrequestreview-4108489666
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

- Diff LGTM
- Verified that `mavproxy` builds on `x86_64-linux`, see the nixpkgs-review result for other platforms
- Verified that `versionCheckHook` now runs correctly
- Verified that running `meta.mainProgram` does _something_

Thanks!

Reviewed-by: thunze <thunze@users.noreply.github.com>
