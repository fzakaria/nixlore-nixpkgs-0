From: "oddlama" <oddlama@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/immich: Trim trailing newline from secretSettings file contents
Date: Sat, 18 Oct 2025 09:15:38 +0000
Message-ID: <453162.c3418086498@nixpkgs.nixlore.dev>
In-Reply-To: <453162@nixpkgs.nixlore.dev>
References: <453162@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453162#issuecomment-3418086498
X-GitHub-Login: oddlama
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'd vote to pivot to `utils.genJqSecretsReplacementSnippet` which I mentioned in the linked PR. This already has the correct behavior and before 25.11 releases we still have the option to switch without causing major breakage.

Unfortunately I haven't had the time to create a sibling script to generate the LoadCredentials stuff yet
