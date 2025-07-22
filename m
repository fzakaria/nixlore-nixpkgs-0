From: "eu90h" <eu90h@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] python3Packages.{langchain,langgraph}: 250730 update
Date: Tue, 22 Jul 2025 18:10:26 +0000
Message-ID: <427212.rc2223426620@nixpkgs.nixlore.dev>
In-Reply-To: <427212@nixpkgs.nixlore.dev>
References: <427212@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427212#discussion_r2223426620
X-GitHub-Login: eu90h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/langchain-google-genai/default.nix b/pkgs/development/python-modules/langchain-google-genai/default.nix

Looks good on this package. I verified the hash number with `nix-prefetch-github`. I then ran a test with `nixpkgs-review pr -p python312Packages.langchain-google-genai --checkout commit 427212` and everything appears to be in working order.
