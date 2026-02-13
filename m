From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixpkgs-review: fix build for structuredAttrs
Date: Fri, 13 Feb 2026 13:38:24 +0000
Message-ID: <485586.c3897301822@nixpkgs.nixlore.dev>
In-Reply-To: <485586@nixpkgs.nixlore.dev>
References: <485586@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485586#issuecomment-3897301822
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If we agree `toGNUCommandLine` and friends don't help here, is there anything else you want me to do?
I could use `lib.flatten` on three sublists that contain the flags and their arguments if you think that helps readability?
