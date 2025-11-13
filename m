From: "leiserfg" <leiserfg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/system-path: files from propagated outputs, like `terminfo`, are superceded by their namesakes from `corePackages`
Date: Thu, 13 Nov 2025 20:52:13 +0000
Message-ID: <461348.c3529665861@nixpkgs.nixlore.dev>
In-Reply-To: <461348@nixpkgs.nixlore.dev>
References: <461348@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/461348#issuecomment-3529665861
X-GitHub-Login: leiserfg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think this is kinda intentional, and caused by the fact that `the-term` and the `the-term.terminfo` are separated outputs as you mentioned, so the question is: why is that the case? I mean, having the terminfo apart is indeed useful (imagine having it in a server to allow the access via ssh). But having the terminal without its own terminfo is indeed weird.
