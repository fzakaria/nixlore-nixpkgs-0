From: "bokicoder" <bokicoder@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/dbus: read dbus files only from the system profile
Date: Wed, 14 Oct 2026 14:55:51 +0000
Message-ID: <573943.c6171275246@nixpkgs.nixlore.dev>
In-Reply-To: <573943@nixpkgs.nixlore.dev>
References: <573943@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573943#issuecomment-6171275246
X-GitHub-Login: bokicoder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So for packages containing session services, there is no dedicated configuration option for registration; they can only be added to `environment.systemPackages`. That said, some people, myself included, dislike this design.

- https://github.com/NixOS/nixpkgs/issues/303078#issuecomment-5364961872
- https://github.com/NixOS/nixpkgs/pull/481862
