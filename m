From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cvc4: fix build with CMake 4
Date: Thu, 09 Oct 2025 14:50:29 +0000
Message-ID: <450288.c3386204994@nixpkgs.nixlore.dev>
In-Reply-To: <450288@nixpkgs.nixlore.dev>
References: <450288@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450288#issuecomment-3386204994
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `substituteInPlace` approach using `--replace-fail` (as done in this PR) would provide the expected trigger when this no longer applies.

Also, there is no upstream.

So I’ll ignore the suggestions above and merge this as-is.
