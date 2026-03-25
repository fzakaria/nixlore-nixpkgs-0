From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildEnv: enable structuredAttrs
Date: Wed, 25 Mar 2026 21:57:56 +0000
Message-ID: <470402.c4130100743@nixpkgs.nixlore.dev>
In-Reply-To: <470402@nixpkgs.nixlore.dev>
References: <470402@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470402#issuecomment-4130100743
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've been tempted to set `__structuredAttrs = true;` on everything I've touched to make things compatible (but usually I haven't) so I'd love to see you do it for this :)

I'm currently trying to get the uses of `passAsFile` sorted, and to get changes to the Haskell builder approved to make it compatible, so I don't plan to touch anything `buildEnv` related if I can help it - I have enough stress from some of these other changes as it is :)
