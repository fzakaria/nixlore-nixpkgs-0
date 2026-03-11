From: "nazarewk" <nazarewk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] edid-generator: use structuredAttrs instead of passAsFile
Date: Wed, 11 Mar 2026 10:06:17 +0000
Message-ID: <498576.c4037997948@nixpkgs.nixlore.dev>
In-Reply-To: <498576@nixpkgs.nixlore.dev>
References: <498576@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498576#issuecomment-4037997948
X-GitHub-Login: nazarewk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

1. doesn't look like the code actualy use the `__structuredAttrs`, it simply writes the envvar using `echo` making it a bit less efficient 
2. I use the upstream version daily and don't have any issues with it (just checked the `/run/current-system/firmware/edid/`), I'll try to confirm after the nixpkgs update (will build for ~2h because i didn't do it for a while)
