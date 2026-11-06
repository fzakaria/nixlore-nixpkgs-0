From: "GraysonTinker" <GraysonTinker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: go: Go 1.25 fails to link on MacOS for certain libraries
Date: Fri, 06 Nov 2026 00:24:08 +0000
Message-ID: <450645.c6673163503@nixpkgs.nixlore.dev>
In-Reply-To: <450645@nixpkgs.nixlore.dev>
References: <450645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/450645#issuecomment-6673163503
X-GitHub-Login: GraysonTinker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think that this would have been fixed by #447364, which changed Go to also use SDK 14.4, thus satisfying the SDK 12 requirement. Reopen if that isn't the case.
ref. this upstream CL: https://go-review.googlesource.com/c/go/+/654376
