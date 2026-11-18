From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cups: do not use configureFlagsArray
Date: Wed, 18 Nov 2026 20:44:43 +0000
Message-ID: <590032.r5964769660@nixpkgs.nixlore.dev>
In-Reply-To: <590032@nixpkgs.nixlore.dev>
References: <590032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590032#pullrequestreview-5964769660
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

IMO these sort of changes aren't really worth the churn as we won't be removing the *Array vars anytime soon, and there's not really much benefit. 

- [x] Builds
- [ ] CA hash matches

CA hash does not match. All store path changes.

Reviewed-by: RossSmyth <RossSmyth@users.noreply.github.com>
