From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.vidstab: migrate to pyproject
Date: Sun, 14 Jun 2026 13:18:07 +0000
Message-ID: <524162.r4492965773@nixpkgs.nixlore.dev>
In-Reply-To: <524162@nixpkgs.nixlore.dev>
References: <524162@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524162#pullrequestreview-4492965773
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
mkdir -p failed for path /homeless-shelter/.config/matplotlib: [Errno 13] Permission denied: '/homeless-shelter'
```

Can we add a `writableTmpDirAsHomeHook`?
