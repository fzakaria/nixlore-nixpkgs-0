From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/llama-swap: add declarative backends.llama-cpp option
Date: Fri, 21 Aug 2026 13:59:35 +0000
Message-ID: <549947.c5370785380@nixpkgs.nixlore.dev>
In-Reply-To: <549947@nixpkgs.nixlore.dev>
References: <549947@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549947#issuecomment-5370785380
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

llama.cpp's default has been 0 for quite a long while I believe. I've not set context sizes manually in my config for probably a year at least & it's always inherited from the gguf settings (then divided by parallel slots)

https://github.com/user-attachments/assets/d0ee6b0a-2258-4dcb-a8a4-820826238e1a
