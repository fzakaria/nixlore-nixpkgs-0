From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fex: 2507.1 -> 2508.1
Date: Sun, 10 Aug 2025 01:02:40 +0000
Message-ID: <431921.c3172275867@nixpkgs.nixlore.dev>
In-Reply-To: <431921@nixpkgs.nixlore.dev>
References: <431921@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431921#issuecomment-3172275867
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**suggestion**: Split up the PR

It'd be better if the version bump was in its own commit separate from the Qt integration. 

**suggestion**: whitespacing and logical separation of arguments

This is just up to your preference, but I personally don't see the reason to add a whitespace between the other arguments and the Qt components/custom logic. The reason being that it then becomes arbitrary in what is separated by whitespace and what isn't and derivation code should always be as uniform as possible. 

**question**: `kdePackages` usage

I'm not an authority on Qt packaging, but why is `kdePackages` used here and not simply just `qt6` I didn't notice a difference on my end (I'm using GNOME so all old qt stuff gets funneled into xwayland anyway).
