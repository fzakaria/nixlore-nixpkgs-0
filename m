From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.pydantic: 2.13.4 -> 2.14.4
Date: Sat, 21 Nov 2026 21:45:45 +0000
Message-ID: <585214.r6008381722@nixpkgs.nixlore.dev>
In-Reply-To: <585214@nixpkgs.nixlore.dev>
References: <585214@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585214#pullrequestreview-6008381722
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The two bump commits should be combined because otherwise pydantic fails to import:

```
SystemError: The installed pydantic-core version (2.50.4) is incompatible with the current pydantic version, which requires 2.46.4. If you encounter this error, make sure that you haven't upgraded pydantic-core manually.
```
