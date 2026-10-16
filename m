From: "lennartmueh" <lennartmueh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] zammad: 7.1.3 -> 7.2.2
Date: Fri, 16 Oct 2026 12:23:56 +0000
Message-ID: <568263.c6215430032@nixpkgs.nixlore.dev>
In-Reply-To: <568263@nixpkgs.nixlore.dev>
References: <568263@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568263#issuecomment-6215430032
X-GitHub-Login: lennartmueh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Zammad 6.5.5 was released yesterday. They backport security fixes there, also no mention of dropping elasticsearch with that version. But they do note:

> Zammad 6.5 has reached end of support. This exceptional release is intended as a temporary security measure and does not extend its support lifecycle.

>  All self-hosted users: We strongly recommend upgrading to Zammad 7.2.2 as soon as possible.

https://zammad.com/en/product/releases/6-5-5

What do you think, shall we backport that release as well? @teutat3s @NetaliDev
