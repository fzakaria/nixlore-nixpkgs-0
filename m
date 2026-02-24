From: "id3v1669" <id3v1669@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] maintainers: add Subserial
Date: Tue, 24 Feb 2026 01:22:02 +0000
Message-ID: <493234.c3948331010@nixpkgs.nixlore.dev>
In-Reply-To: <493234@nixpkgs.nixlore.dev>
References: <493234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493234#issuecomment-3948331010
X-GitHub-Login: id3v1669
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> running the script would take care of all that

It should update hashes and `cargoDeps`, but there were some breaking changes, so dependencies in `buildInputs` and `nativeBuildInputs` need to be added.
> prep the commit

Yes, draft pr would be great. Just tag me there after you are done.
