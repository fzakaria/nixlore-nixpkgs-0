From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: firefox: UI renders no text
Date: Mon, 27 Jul 2026 12:37:01 +0000
Message-ID: <546204.c5091370620@nixpkgs.nixlore.dev>
In-Reply-To: <546204@nixpkgs.nixlore.dev>
References: <546204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/546204#issuecomment-5091370620
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Two venues to fix this:

- https://github.com/NixOS/nixpkgs/pull/546288 (release-26.05, more targeted, not a backport)
- https://github.com/NixOS/nixpkgs/pull/546281 (staging, backport)
