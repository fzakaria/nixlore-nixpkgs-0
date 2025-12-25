From: "limwa" <limwa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/gnome: enable ibus to fix keyboard handling
Date: Thu, 25 Dec 2025 00:24:35 +0000
Message-ID: <473607.c3690646184@nixpkgs.nixlore.dev>
In-Reply-To: <473607@nixpkgs.nixlore.dev>
References: <473607@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473607#issuecomment-3690646184
X-GitHub-Login: limwa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> >We might want to add release notes.
> 
> Isn't this just a low-level implementation detail (that I wish I didn't have to know about)?

For the vast majority of users, yes, it's just a small implementation detail, but for some users, having an input method enabled can change the behavior of some applications. It doesn't hurt to mention it in the release notes, because that way people have a quick and easy way to know what changed and why, if they ever run into a problem.
