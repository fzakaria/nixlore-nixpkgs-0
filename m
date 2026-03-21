From: "viraptor" <viraptor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] element-desktop: fix darwin build
Date: Sat, 21 Mar 2026 20:36:00 +0000
Message-ID: <501797.c4104335225@nixpkgs.nixlore.dev>
In-Reply-To: <501797@nixpkgs.nixlore.dev>
References: <501797@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501797#issuecomment-4104335225
X-GitHub-Login: viraptor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is weird, I've had 2 people build it and it just worked. Not sure why this check was different @SuperSandroBot
I'll do some digging. Strip should definitely *not* run on the icon file.
