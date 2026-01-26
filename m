From: "lf-" <lf-@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: swift on darwin
Date: Mon, 26 Jan 2026 20:20:03 +0000
Message-ID: <483584.c3801579720@nixpkgs.nixlore.dev>
In-Reply-To: <483584@nixpkgs.nixlore.dev>
References: <483584@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/483584#issuecomment-3801579720
X-GitHub-Login: lf-
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Should we remove the `static_assert` in a patch in the meantime? This is kind of a nasty regression as it breaks `pre-commit` among other things.

Also, do we know what changed? Is it a clang update, a swift update, a library update?

In the future, should we add `dotnet-sdk` as a blocker for merging staging somehow? (unsure the exact set it needs to go into)
