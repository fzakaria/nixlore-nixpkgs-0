From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] nim: huge refactor of versioning
Date: Sun, 30 Nov 2025 15:06:29 +0000
Message-ID: <461756.c3592654136@nixpkgs.nixlore.dev>
In-Reply-To: <461756@nixpkgs.nixlore.dev>
References: <461756@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461756#issuecomment-3592654136
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
evaluation warning: warning: requiredNimVersion is deprecated and will be removed in a future release; please update your configuration.
```
The problem is you're unconditionally setting `requiredNimVersion` so this warning will always be present.
