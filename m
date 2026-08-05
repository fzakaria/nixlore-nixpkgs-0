From: "NyCodeGHG" <NyCodeGHG@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/prowlarr: a custom dataDir is chowned away from the DynamicUser by systemd-tmpfiles, breaking the service while it stays "active"
Date: Wed, 05 Aug 2026 07:31:39 +0000
Message-ID: <549165.c5188895583@nixpkgs.nixlore.dev>
In-Reply-To: <549165@nixpkgs.nixlore.dev>
References: <549165@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/549165#issuecomment-5188895583
X-GitHub-Login: NyCodeGHG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not able to reproduce this with your provided snippet.
`curl -s http://127.0.0.1:9696/ping` always returns `{"status":"OK"}` for me.

Please disclose any LLM usage (if applicable) used for creating this issue.
