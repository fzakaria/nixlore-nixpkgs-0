From: "ruffsl" <ruffsl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] networkmanager: enable firewalld support
Date: Fri, 21 Nov 2025 16:19:21 +0000
Message-ID: <463498.c3563746496@nixpkgs.nixlore.dev>
In-Reply-To: <463498@nixpkgs.nixlore.dev>
References: <463498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463498#issuecomment-3563746496
X-GitHub-Login: ruffsl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I guess you also have to add `services.firewalld.packages = [ networkmanager ];` to networkmanager module, to make https://github.com/NetworkManager/NetworkManager/blob/main/data/nm-shared.xml work?

Novice here. Is that expected to be done via user config, or upstreamed in another PR?
