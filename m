From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] folly,fizz,mvfst,wangle,fbthrift,fb303,edencommon,watchman: 2026.01.19.00 -> 2026.07.27.00
Date: Wed, 12 Aug 2026 18:06:31 +0000
Message-ID: <547897.c5270725995@nixpkgs.nixlore.dev>
In-Reply-To: <547897@nixpkgs.nixlore.dev>
References: <547897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547897#issuecomment-5270725995
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unfortunately, x86_64-linux goes even worse and breaks on `edencommon` already (not getting to `watchman`).  The darwin error is from fmt and this linux error also looks like consequence of something in PR #550199
