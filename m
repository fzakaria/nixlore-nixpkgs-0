From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] poetry: 2.4.3 -> 2.5.1, fix makeWrapperArgs
Date: Fri, 16 Oct 2026 16:53:44 +0000
Message-ID: <570486.c6220436457@nixpkgs.nixlore.dev>
In-Reply-To: <570486@nixpkgs.nixlore.dev>
References: <570486@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570486#issuecomment-6220436457
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`poetry-core` is a very large rebuild (though it's not detected here), so we can't take it into `staging-next` now.  I failed to extract a portion of this PR that would fix `poetry`.  Though we could push the trivial makewrapper part at least to move the error log to something more interesting.
