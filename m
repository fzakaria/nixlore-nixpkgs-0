From: "tadfisher" <tadfisher@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Tracking: Build Failures with CMake 4
Date: Thu, 09 Oct 2025 20:47:03 +0000
Message-ID: <445447.c3387442345@nixpkgs.nixlore.dev>
In-Reply-To: <445447@nixpkgs.nixlore.dev>
References: <445447@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/445447#issuecomment-3387442345
X-GitHub-Login: tadfisher
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I hope the newly-formed nixpkgs core team is looking at this. The change was made to `staging` in May; it shouldn't be unreasonable to expect that downstream breakage is fixed there before breaking 100+ packages in `master` five months later.

There's a more philosophical problem underlying this, which is a tension between the nixpkgs single-version policy and upstream expectations of how build systems work. We maintain major versions of other build tools separately, notably Gradle, because these tools don't attempt to maintain backward-compatibility between major versions. An upstream project generally does not expect nor test that they build with later versions of a build system than what they build with themselves.
