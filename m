From: "jf-uu" <jf-uu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nodejs: call configure.py directly
Date: Sun, 26 Jul 2026 23:05:05 +0000
Message-ID: <536002.c5085823665@nixpkgs.nixlore.dev>
In-Reply-To: <536002@nixpkgs.nixlore.dev>
References: <536002@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536002#issuecomment-5085823665
X-GitHub-Login: jf-uu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This appears to have broken cross-compilation of `nodejs`: #543641

Seems like it should be using the host Python to run the script.
