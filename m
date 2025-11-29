From: "VeilSilence" <VeilSilence@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: cuda_compat-12.8
Date: Sat, 29 Nov 2025 11:27:13 +0000
Message-ID: <465920.c3591591320@nixpkgs.nixlore.dev>
In-Reply-To: <465920@nixpkgs.nixlore.dev>
References: <465920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/465920#issuecomment-3591591320
X-GitHub-Login: VeilSilence
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You probably hitting same issue as I did in https://github.com/NixOS/nixpkgs/issues/458799
Is short: Set `allowUnsupportedSystem = true;` to false in your config.
