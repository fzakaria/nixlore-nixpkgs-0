From: "mr-kitten25565" <mr-kitten25565@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/llama-swap: add declarative backends.llama-cpp option
Date: Thu, 20 Aug 2026 21:42:21 +0000
Message-ID: <549947.c5362169135@nixpkgs.nixlore.dev>
In-Reply-To: <549947@nixpkgs.nixlore.dev>
References: <549947@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549947#issuecomment-5362169135
X-GitHub-Login: mr-kitten25565
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@06kellyjac you mentioned not setting a default for context size.
currently there is no default set context size so its automatically set to 512. would it be better to set the default to "0" so it reads the guff file for the value or just leave it?
