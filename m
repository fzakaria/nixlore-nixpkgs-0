From: "airone01" <airone01@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] searchix: init at 0.4.4
Date: Thu, 05 Mar 2026 19:09:43 +0000
Message-ID: <496233.c4007098820@nixpkgs.nixlore.dev>
In-Reply-To: <496233@nixpkgs.nixlore.dev>
References: <496233@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496233#issuecomment-4007098820
X-GitHub-Login: airone01
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@liberodark it's worth mentioning that I could not get the `generate-error-page` subcommand of Searchix to work on the Debian CI. I believe it to be a command to pre-generate the error pages, and that Searchix works even if we don't pregen them. Hence I kept the condition.
