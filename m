From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/home-assistant: open sonos component specific ports when in use and openFirewall is true
Date: Thu, 19 Mar 2026 23:55:41 +0000
Message-ID: <497705.rc2963342049@nixpkgs.nixlore.dev>
In-Reply-To: <497705.rc2963175999@nixpkgs.nixlore.dev>
References: <497705@nixpkgs.nixlore.dev> <497705.rc2963175999@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497705#discussion_r2963342049
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/home-automation/home-assistant.nix b/nixos/modules/services/home-automation/home-assistant.nix

How about `openFirewallForComponents`?
And update `openFirewall`'s description to say something about the frontend?
