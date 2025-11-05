From: "LunNova" <LunNova@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] go: only apply PIE by default when CGO is enabled
Date: Wed, 05 Nov 2025 23:00:34 +0000
Message-ID: <458867.c3493973854@nixpkgs.nixlore.dev>
In-Reply-To: <458867@nixpkgs.nixlore.dev>
References: <458867@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458867#issuecomment-3493973854
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Updated the patch description to note that I'd prefer this to be short lived and to work with upstream, with a TODO for myself, made the -bin-type tests only exist for Linux.

I'm still not sure if in the long term turning off PIE when CGO is disabled is correct, but we could re-enable that after branch-off instead of it landing less than a month before the release.
