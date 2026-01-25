From: "pancaek" <pancaek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] mkFont: init builder (also migrate fonts as proof-of-concept)
Date: Sun, 25 Jan 2026 02:46:34 +0000
Message-ID: <483493.c3795862870@nixpkgs.nixlore.dev>
In-Reply-To: <483493@nixpkgs.nixlore.dev>
References: <483493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483493#issuecomment-3795862870
X-GitHub-Login: pancaek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

running into an issue with multioutput when no woff are found, because then we have an empty output and nix gets angry, we'd have to get nix to compute `hasWebfont` for us so that we can conditionally add webfont output at eval-time if we want this to be automatic. I tried a few things, but got basically nowhere, so any suggestions would be very welcome, seems like we need recursion and i'm Struggling. Might not be possible tbh, so the previous commit might be our best bet overall.
