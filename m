From: "theCapypara" <theCapypara@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnome-nettool: drop
Date: Tue, 11 Aug 2026 15:30:01 +0000
Message-ID: <551530.c5255250760@nixpkgs.nixlore.dev>
In-Reply-To: <551530@nixpkgs.nixlore.dev>
References: <551530@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551530#issuecomment-5255250760
X-GitHub-Login: theCapypara
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We just had some discussion about this on Matrix, it might be good to use `lib.warnOnInstantiate` first, at least until the end of cycle, in case there are potential users relying on the tool (though I don't know about the risk for this specific package).
