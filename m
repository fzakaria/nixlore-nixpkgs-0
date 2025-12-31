From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gemini-cli: fix build by pinning nodejs to v22
Date: Wed, 31 Dec 2025 00:45:02 +0000
Message-ID: <475393.c3700937570@nixpkgs.nixlore.dev>
In-Reply-To: <475393@nixpkgs.nixlore.dev>
References: <475393@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475393#issuecomment-3700937570
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

re qwen:
@taranarmo that's same build error as i got with gemini-cli, so try pining nodejs to 22 :-)

as for proper fix, I would start by regenerating lock file using nodejs 24, might have some time today to give that a try

re darwin error, I don't know whats really going on :shrug:
