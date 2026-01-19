From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] typst: add `fonts` to the wrapper
Date: Mon, 19 Jan 2026 21:08:40 +0000
Message-ID: <481751.c3770124431@nixpkgs.nixlore.dev>
In-Reply-To: <481751@nixpkgs.nixlore.dev>
References: <481751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481751#issuecomment-3770124431
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Personally I do not agree with this change. In the same reason that you don't add shared libraries to a GCC wrapper. Dependencies should be driven by the package builder, not the compiler.
