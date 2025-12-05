From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] paperless-ngx: 2.19.6 -> 2.20.0
Date: Fri, 05 Dec 2025 21:35:03 +0000
Message-ID: <464405.c3618675129@nixpkgs.nixlore.dev>
In-Reply-To: <464405@nixpkgs.nixlore.dev>
References: <464405@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464405#issuecomment-3618675129
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This broke pretix:
```
Checking runtime dependencies for pretix-2025.10.0-py3-none-any.whl
  - bleach==6.2.* not satisfied by version 6.3.0
```
Why did nobody run nixpkgs-review?
