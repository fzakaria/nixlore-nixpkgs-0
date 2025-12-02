From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.llama-cpp-python: disable pythonImportsCheck when cudaSupport is enabled
Date: Tue, 02 Dec 2025 21:50:13 +0000
Message-ID: <465751.c3604113652@nixpkgs.nixlore.dev>
In-Reply-To: <465751@nixpkgs.nixlore.dev>
References: <465751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465751#issuecomment-3604113652
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Well... Unfortunately, pythonImportsCheck of all packages that depend on and import llama-cpp-python will fail too.

If you really care, one approach could be to propagate a hook that, at the least, displays a meaningful error message if `pythonImportsCheck` fails, or, at the most, disables the check with a warning
