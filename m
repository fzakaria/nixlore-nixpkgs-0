From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: renovate
Date: Wed, 03 Sep 2025 11:24:26 +0000
Message-ID: <439811.c3248833174@nixpkgs.nixlore.dev>
In-Reply-To: <439811@nixpkgs.nixlore.dev>
References: <439811@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/439811#issuecomment-3248833174
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm fairly certain the cause is fe6cb717e302, cc @aduh95

In the release notes (https://github.com/nodejs/node/releases/tag/v22.18.0) I didn't find related changes.

Bisected (until I got a staging-rebuild):
```
git bisect good fc756aa6f5d3e2e5666efcf865d190701fef150a
git bisect bad 7bdd4dc322b396c345b0c4c57627c8fe140c188b
```
