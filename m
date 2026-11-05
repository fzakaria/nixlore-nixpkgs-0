From: "taranarmo" <taranarmo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gemini-cli: 0.47.0 -> 0.67.0
Date: Thu, 05 Nov 2026 08:50:13 +0000
Message-ID: <581134.c6653754862@nixpkgs.nixlore.dev>
In-Reply-To: <581134@nixpkgs.nixlore.dev>
References: <581134@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581134#issuecomment-6653754862
X-GitHub-Login: taranarmo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

TL;DR: if we want the package to be updated we need to patch it downstream either way, my patch is not a part of any upstream branch yet. 

Since the commit is not upstream yet (and probably won't be considering their current policy), it would be even better to vendor the patch (I believe if I remove this commit from my fork it might be garbage collected by Github, I don't plan removing it but it worth noting). My idea was to ease maintenance of the package in nixpkgs as either patching is rather fragile ATM (each minor patched dependency bump will require manual intervention). Also I don't know who uses gemini-cli now, real users could also switch to `llm-agents` (also we could apply similar fix https://github.com/numtide/llm-agents.nix/blob/main/packages/gemini-cli/align-pins-to-lock.mjs).
