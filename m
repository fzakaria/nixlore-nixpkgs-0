From: "euank" <euank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Anki: Conflicting subpaths
Date: Sun, 31 Aug 2025 16:48:58 +0000
Message-ID: <438598.c3240269227@nixpkgs.nixlore.dev>
In-Reply-To: <438598@nixpkgs.nixlore.dev>
References: <438598@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/438598#issuecomment-3240269227
X-GitHub-Login: euank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the report @eyJhb, appreciated!

I agree that anki properly shouldn't be including those files by default.

I've put up a PR that I think should fix that conflict over here, if you want to verify it works for you: https://github.com/NixOS/nixpkgs/pull/438958
