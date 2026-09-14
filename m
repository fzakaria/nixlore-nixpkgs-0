From: "ImSapphire" <ImSapphire@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wivrn: 26.6.2 -> 26.9
Date: Mon, 14 Sep 2026 17:51:05 +0000
Message-ID: <562838.c5668272111@nixpkgs.nixlore.dev>
In-Reply-To: <562838@nixpkgs.nixlore.dev>
References: <562838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562838#issuecomment-5668272111
X-GitHub-Login: ImSapphire
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since it contains a breaking change (no more PulseAudio support), are we able to backport it? I think we can, since WiVRn does count as a service "that would fail without up-to-date client software" (though in this case I suppose it's more like "without up-to-date server software", on the Meta store there is a release channel for the previous version but eh....).
