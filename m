From: "JamieMagee" <JamieMagee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux/kernel: support empty-string values via `lib.kernel.freeform ""`
Date: Wed, 02 Sep 2026 03:11:38 +0000
Message-ID: <517382.c5503751491@nixpkgs.nixlore.dev>
In-Reply-To: <517382@nixpkgs.nixlore.dev>
References: <517382@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517382#issuecomment-5503751491
X-GitHub-Login: JamieMagee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@doronbehar Taken, thanks. The merged pass does read better, and dropping `%emptyStringAnswers` is safe (the value group is `(.*\S)`, so `$answers{...}` can only be empty when the line had no value at all).

I just made a few edits to the comments. Nothing major.
