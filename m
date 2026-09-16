From: "utopiatopia" <utopiatopia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] auto-editor: 31.0.0 -> 31.6.0
Date: Wed, 16 Sep 2026 12:11:10 +0000
Message-ID: <553500.c5697196409@nixpkgs.nixlore.dev>
In-Reply-To: <553500@nixpkgs.nixlore.dev>
References: <553500@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553500#issuecomment-5697196409
X-GitHub-Login: utopiatopia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have a little more testing, and everything looks okay. However, there's an issue with the 26.5.0 and 26.6.0 versions on `aarch64-linux`. There's an issue where attempting to edit a video without re-encoding the entire thing takes absurdly long (on the span of hours). I couldn't replicate this on the other platforms or using the official binaries. I'll investigate this later, however if anyone wants to investigate this, feel free to.
