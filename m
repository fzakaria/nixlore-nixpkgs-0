From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc: document desktopToDarwinBundle hook
Date: Sun, 24 May 2026 15:52:27 +0000
Message-ID: <522725.c4529223622@nixpkgs.nixlore.dev>
In-Reply-To: <522725@nixpkgs.nixlore.dev>
References: <522725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522725#issuecomment-4529223622
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> only open question: why does this require __structuredAttrs ?

It does not, but since there it is required in Nixpkgs now, and also a very good idea to just always have enabled, I think enabling it in examples is a good thing for leading by example.
