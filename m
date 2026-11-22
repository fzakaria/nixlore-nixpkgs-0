From: "lennartmueh" <lennartmueh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] apostrophe: 3.4 -> 3.5
Date: Sun, 22 Nov 2026 07:36:37 +0000
Message-ID: <576276.c7076016051@nixpkgs.nixlore.dev>
In-Reply-To: <576276@nixpkgs.nixlore.dev>
References: <576276@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576276#issuecomment-7076016051
X-GitHub-Login: lennartmueh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OK, so this was painful… @sternenseemann it's working now.

AI disclosure: Started using Claude Fable 5.2 to debug (which also was no fun). The patches for chdir and typst are written by the LLM. Functionality tested by me.

`apostrophe` now produces mathjax as PDF (with the new dependency typst introduced with this version) and as HTML (where it does not load mathjax from CDN) perfectly fine.
