From: "abysssol" <abysssol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] ollama: 0.12.3 -> 0.12.5
Date: Sat, 18 Oct 2025 06:56:48 +0000
Message-ID: <452000.c3417917796@nixpkgs.nixlore.dev>
In-Reply-To: <452000@nixpkgs.nixlore.dev>
References: <452000@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452000#issuecomment-3417917796
X-GitHub-Login: abysssol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> In the past has automatically falling back to CPU when the local ISA isn't supported worked?

Yes, though it's been a while; ollama's architecture has changed quite a bit, and I don't remember if it ever happened with the current runner architecture.

If it's working correctly for you, I'd hope that it does for most people. Unfortunately, the ollama package has had lots of bugs and broken builds for as long as I've worked on it, to a frustrating degree; as long as it works for most people, I guess it's good enough. Do you think it's ready to merge?
