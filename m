From: "RafaelKr" <RafaelKr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] update netbird server modules
Date: Sun, 23 Aug 2026 23:00:51 +0000
Message-ID: <487367.c5388958545@nixpkgs.nixlore.dev>
In-Reply-To: <487367@nixpkgs.nixlore.dev>
References: <487367@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487367#issuecomment-5388958545
X-GitHub-Login: RafaelKr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This is probably already accounted for, but I just wanted to make sure- when you say starting with the embedded IdP, do you mean to say that external IdP would become unavailable until a later PR?
> I prefer an external IdP, so I need to be able to set that up even if embedded is the default going forward

You can still use the same `oidcConfigEndpoint` option which is already available in the current netbird module on the stable channel. Enabling the embedded IdP is fully optional.

Edit: A little clarification: NetBird uses embedded as their new default, but for the NixOS module you still need to actively decide if you enable the embedded IdP or if you set the `oidcConfigEndpoint`.
