From: "stepbrobd" <stepbrobd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: caddy.withPlugins + protomaps/go-pmtiles/caddy
Date: Fri, 01 Aug 2025 13:11:16 +0000
Message-ID: <430090.c3144545964@nixpkgs.nixlore.dev>
In-Reply-To: <430090@nixpkgs.nixlore.dev>
References: <430090@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/430090#issuecomment-3144545964
X-GitHub-Login: stepbrobd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Np. I'll keep this issue open until `doInstallCheck` is lifted into `withPlugins` arguments. In the meantime, please use override (what you are currently doing) to disable install check phase, or override the script.
