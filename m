From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: tuxguitar
Date: Sun, 16 Nov 2025 12:44:25 +0000
Message-ID: <462058.c3538714403@nixpkgs.nixlore.dev>
In-Reply-To: <462058@nixpkgs.nixlore.dev>
References: <462058@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/462058#issuecomment-3538714403
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@telometto fyi the correct jobset would be `trunk-combined` not `staging-next` - https://hydra.nixos.org/build/313266936 - and it failed due a dependency (`swt`).
