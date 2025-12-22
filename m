From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Why is promtail under loki package?
Date: Mon, 22 Dec 2025 11:10:37 +0000
Message-ID: <462854.c3681611731@nixpkgs.nixlore.dev>
In-Reply-To: <462854@nixpkgs.nixlore.dev>
References: <462854@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/462854#issuecomment-3681611731
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a Go application, I'd be very surprised if we have this here. Prior art on how simple this is to do: https://github.com/nix-community/authentik-nix/blob/main/components/gopkgs.nix#L71-L74

That being said, promtail is deprecated anyways and will have to be dropped sooner or later, so maybe the correct resolution is to switch to alloy?
