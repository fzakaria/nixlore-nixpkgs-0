From: "afh" <afh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] egctl: init at 1.5.1
Date: Tue, 23 Sep 2025 14:06:53 +0000
Message-ID: <428636.c3324176881@nixpkgs.nixlore.dev>
In-Reply-To: <428636@nixpkgs.nixlore.dev>
References: <428636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428636#issuecomment-3324176881
X-GitHub-Login: afh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not sure if the nixpkgs-review failures on linux are an entirely different or a follow-up error, yet nixpkgs-review failed with
```
vendor/github.com/replicatedhq/troubleshoot/pkg/collect/mssql.go:12:2: cannot find module providing package github.com/microsoft/go-mssqldb: import lookup disabled by -mod=vendor
```

See details in previous comment.

Any idea what might be causing this, @maxbrunet?
