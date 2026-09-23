From: "afh" <afh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] got: 0.127 -> 0.128
Date: Wed, 23 Sep 2026 17:17:33 +0000
Message-ID: <560491.c5799422238@nixpkgs.nixlore.dev>
In-Reply-To: <560491@nixpkgs.nixlore.dev>
References: <560491@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560491#issuecomment-5799422238
X-GitHub-Login: afh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Builds with [nixpkgs-review-gha](https://github.com/nixpkgs-review-gha) fail to due:

```
         > trying https://gameoftrees.org/releases/portable/got-portable-0.128.tar.gz
         > curl: (28) Failed to connect to gameoftrees.org:443 after 75381 ms: Could not connect to server
```

possibly the GH Actions workers are being blocked from upstream.
Building locally seems to work just fine.
