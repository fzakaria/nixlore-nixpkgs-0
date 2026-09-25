From: "shymega" <shymega@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] osv-scanner: add passthru.updateScript
Date: Fri, 25 Sep 2026 09:41:32 +0000
Message-ID: <566630.c5830256934@nixpkgs.nixlore.dev>
In-Reply-To: <566630@nixpkgs.nixlore.dev>
References: <566630@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566630#issuecomment-5830256934
X-GitHub-Login: shymega
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ap-1 I think it's best to do that in a follow-up PR than this one.

I'm not even sure if `versionCheckHook` will work, because we skip the checkPhase on this package. Maybe we should stick with the `passthru` method.
