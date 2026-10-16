From: "lennartmueh" <lennartmueh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] zammad: 7.1.3 -> 7.2.2
Date: Fri, 16 Oct 2026 12:39:03 +0000
Message-ID: <568263.c6215682325@nixpkgs.nixlore.dev>
In-Reply-To: <568263@nixpkgs.nixlore.dev>
References: <568263@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568263#issuecomment-6215682325
X-GitHub-Login: lennartmueh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Anyways: I don't think that it would be possible to "downgrade" to Zammad because it one major version below, and I don't know if downgrading is supported even on the same major version of Zammad.

Yeah, I agree.

> > If we do merge this PR now then, shall we make users aware via an module assertion, …?
> 
> @lennartmueh Do you still plan to add this assertion?

Forgot to comment on that before: Since elasticsearch was not supported in the module anyway, there's no good way to add such an assertion. I'd stick to Release Notes and breaking changes discourse thread.
