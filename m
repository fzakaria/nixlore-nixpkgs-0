From: "kachick" <kachick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lima: 1.2.2 -> 2.0.3
Date: Sun, 14 Dec 2025 08:41:57 +0000
Message-ID: <461178.c3650486659@nixpkgs.nixlore.dev>
In-Reply-To: <461178@nixpkgs.nixlore.dev>
References: <461178@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461178#issuecomment-3650486659
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I want to step away from this backport. I am not confident it meets the policy regarding:

>major package version updates with breaking changes are also acceptable for
>Security critical applications, such as `firefox` and `chromium` 

Also, backporting a breaking change this late after the 25.11 release could cause user confusion.
