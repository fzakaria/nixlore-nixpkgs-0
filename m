From: "limwa" <limwa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: ceph
Date: Mon, 17 Nov 2025 01:42:24 +0000
Message-ID: <462362.c3539633656@nixpkgs.nixlore.dev>
In-Reply-To: <462362@nixpkgs.nixlore.dev>
References: <462362@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/462362#issuecomment-3539633656
X-GitHub-Login: limwa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That PR is indeed more desirable. Either way, because it seems there are still some points to be addressed, I'll be creating two PRs that together will fix this build failure, and can serve as a fix in the meantime until the PR you mentioned is merged.

PRs: #462435 and #462437. I've managed to build `ceph` and its tests with these two PRs applied.
