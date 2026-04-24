From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [Backport release-25.11] pdudaemon: init at 1.1.1
Date: Fri, 24 Apr 2026 14:43:29 +0000
Message-ID: <513089.c4314025737@nixpkgs.nixlore.dev>
In-Reply-To: <513089@nixpkgs.nixlore.dev>
References: <513089@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513089#issuecomment-4314025737
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

25.11 doesn't support `finalAttrs` for Python packages, so you'll need to [manually backport your changes](https://github.com/NixOS/nixpkgs/blob/4f5227c3cd154525a0ccd7de1fe1fb697d5e03d0/CONTRIBUTING.md#manually-backporting-changes) if you want pdudaemon to be available on the stable branch as well.
