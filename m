From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] networkmanager: enable firewalld support
Date: Thu, 20 Nov 2025 15:01:32 +0000
Message-ID: <463498.c3558521062@nixpkgs.nixlore.dev>
In-Reply-To: <463498@nixpkgs.nixlore.dev>
References: <463498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463498#issuecomment-3558521062
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The effect of enabling this option is installing this zone file (Edit: it adds other firewalld integration as well):

https://github.com/NetworkManager/NetworkManager/blob/main/data/nm-shared.xml

If nm applies this zone by itself, this may break the user's assumption of network sharing, which is our current mutually accessible mode.
