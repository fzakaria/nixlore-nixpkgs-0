From: "zh4ngx" <zh4ngx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: beeper: journalctl spam
Date: Mon, 02 Feb 2026 10:48:40 +0000
Message-ID: <486164.c3834372707@nixpkgs.nixlore.dev>
In-Reply-To: <486164@nixpkgs.nixlore.dev>
References: <486164@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/486164#issuecomment-3834372707
X-GitHub-Login: zh4ngx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@eiis1000 there's a fix for the `unstable` version launch issue you're seeing: https://github.com/NixOS/nixpkgs/pull/484180

as for the logging, yes, perhaps we could try different logging levels. which version did this logging start? was it by chance around the texts.com merger? (i think there was a major version bump)
