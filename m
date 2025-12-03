From: "Moraxyc" <Moraxyc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] acli: init at 1.3.7
Date: Wed, 03 Dec 2025 17:15:23 +0000
Message-ID: <446714.c3607921855@nixpkgs.nixlore.dev>
In-Reply-To: <446714@nixpkgs.nixlore.dev>
References: <446714@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446714#issuecomment-3607921855
X-GitHub-Login: Moraxyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> │ Failed to start STDIO MCP server: atlassian (command:                       │
> │ /home/ma/.local/share/acli/1.3.7-stable/plugin/rovodev/at...              │

Are there any more logs available? Since I don't have a Rovodev subscription, I cannot fully test it myself. 

I think this is all we can do for now. `buildFHSEnv` provides a standard environment for these binaries to run, though it is possible there are extra dependencies I am unaware of. Hopefully, someone with more knowledge of atlassian can help out with the rest.
