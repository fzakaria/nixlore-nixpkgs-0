From: "jchv" <jchv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: clang-tools: clangd broken after staging-next 2025-11-02 merge
Date: Sat, 06 Dec 2025 16:21:25 +0000
Message-ID: <463367.c3620652317@nixpkgs.nixlore.dev>
In-Reply-To: <463367@nixpkgs.nixlore.dev>
References: <463367@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/463367#issuecomment-3620652317
X-GitHub-Login: jchv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't _think_ there is a formal schedule for the progression of staging. The only formal document about staging processes I know of is this old RFC:

https://github.com/NixOS/rfcs/blob/master/rfcs/0026-staging-workflow.md

...which does not define when things merge.

Unfortunately that means it may take a while.

I think [this tool](https://nixpkgs-tracker.ocfox.me/?pr=462747) should be able to track the progress, but as of now it doesn't seem the change has made its way to normal `staging-next`.
