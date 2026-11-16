From: "kilianar" <kilianar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: manim
Date: Mon, 16 Nov 2026 19:39:19 +0000
Message-ID: <589083.c6927081314@nixpkgs.nixlore.dev>
In-Reply-To: <589083@nixpkgs.nixlore.dev>
References: <589083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/589083#issuecomment-6927081314
X-GitHub-Login: kilianar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like this is caused by Manim being incompatible with Pillow 13. This was fixed upstream in https://github.com/ManimCommunity/manim/pull/5074.

`unstable` already includes [manim 0.22.1](https://github.com/ManimCommunity/manim/releases/tag/v0.22.1), which contains this fix.
