From: "hgl" <hgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Docs: what to do with commonmark directives?
Date: Sun, 06 Sep 2026 15:34:24 +0000
Message-ID: <560490.c5560270314@nixpkgs.nixlore.dev>
In-Reply-To: <560490@nixpkgs.nixlore.dev>
References: <560490@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/560490#issuecomment-5560270314
X-GitHub-Login: hgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Some ideas:

How about we detect the :::{ syntax, and if it exists, issue a warning saying this syntax is deprecated and still use our own parser. After some deprecation period, we remove this custom parser and just break downstream.

Otherwise we use the remark parser or Sätteri.

We probably should do a thorough search on such custom syntax that we consider deprecated.
