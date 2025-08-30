From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: holos: build failure in restricted environment (Darwin)
Date: Sat, 30 Aug 2025 16:57:33 +0000
Message-ID: <438457.c3239401983@nixpkgs.nixlore.dev>
In-Reply-To: <438457@nixpkgs.nixlore.dev>
References: <438457@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/438457#issuecomment-3239401983
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@cameronraysmith thanks for the analysis.

FWIW this issue potentially affects those running something like nixpkgs-review on any of the package's dependency. (Which is how I triggered it.)
