From: "schmittlauch" <schmittlauch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] seafile-shared: 9.0.15 -> 9.0.20
Date: Fri, 03 Jul 2026 21:05:03 +0000
Message-ID: <477730.r4628033826@nixpkgs.nixlore.dev>
In-Reply-To: <477730@nixpkgs.nixlore.dev>
References: <477730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477730#pullrequestreview-4628033826
X-GitHub-Login: schmittlauch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

- [x] built successfully on linux-x86_64
- [x] tested in conjunction with seafile-client

The [client changelog](https://manual.seafile.com/latest/changelog/client-changelog/#9019-20260625) mentions a fixed SQL injection, so this concerns security.
As the client consists of both seafile-shared as well as seafile-client and I have not checked the exact affected code, I'll just update both packages.

Reviewed-by: schmittlauch <schmittlauch@users.noreply.github.com>
