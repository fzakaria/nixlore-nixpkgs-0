From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nextcloud-notify_push: make extraApps.notify_push overridable
Date: Sun, 26 Oct 2025 06:57:41 +0000
Message-ID: <455437.c3448071205@nixpkgs.nixlore.dev>
In-Reply-To: <455437@nixpkgs.nixlore.dev>
References: <455437@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455437#issuecomment-3448071205
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> What if I want to patch the app to try out some new feature I implement for notify_push? Uncommon use case but possible.

Isn't this what you usually do `mkForce` for, then?
