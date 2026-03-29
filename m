From: "eyJhb" <eyJhb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ALVR: Errors with 'Failed to create VAAPI encoder'
Date: Sun, 29 Mar 2026 21:03:24 +0000
Message-ID: <469740.c4151085928@nixpkgs.nixlore.dev>
In-Reply-To: <469740@nixpkgs.nixlore.dev>
References: <469740@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/469740#issuecomment-4151085928
X-GitHub-Login: eyJhb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

PR for using ffmpeg_7, and fixing the VAAPI error is here https://github.com/NixOS/nixpkgs/pull/504702 , but keep in mind, that doesn't fix the bug where it will "crash". But I don't dare make a PR for my very hacky solution, as I have NO idea of the consequences of this.

But damn, it would be nice to get ALVR to upgrade to ffmpeg 8, and then for us to be able to use their custom ffmpeg patches as well.
