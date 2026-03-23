From: "niklaskorz" <niklaskorz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] librechat: 0.8.0 -> 0.8.4
Date: Mon, 23 Mar 2026 08:42:16 +0000
Message-ID: <497688.c4108921885@nixpkgs.nixlore.dev>
In-Reply-To: <497688@nixpkgs.nixlore.dev>
References: <497688@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497688#issuecomment-4108921885
X-GitHub-Login: niklaskorz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Build and test passes now, the npmConfigHook didn't patch the client package's node_modules, which led to vite not being executable
