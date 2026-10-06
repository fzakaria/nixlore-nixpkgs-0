From: "c2fc2f" <c2fc2f@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/kanidm: assertion is too restrictive (especially since `entryManagement.migrations`)
Date: Tue, 06 Oct 2026 12:52:40 +0000
Message-ID: <570809.c6016673878@nixpkgs.nixlore.dev>
In-Reply-To: <570809@nixpkgs.nixlore.dev>
References: <570809@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/570809#issuecomment-6016673878
X-GitHub-Login: c2fc2f
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Are you mixing entry management and provision?

In my actual case, yes, but I've had this problem before (before entry management was integrated) because there are account and groups created by default that can't be used in the NixOS provisioning module.

*Note: I use both provisioning and entry management because entry management overrides the settings for accounts and groups, whereas provisioning adds them (and removes them when necessary)*
