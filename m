From: "Elec3137" <Elec3137@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/niri: add extraPackages
Date: Tue, 05 May 2026 04:20:27 +0000
Message-ID: <514937.c4376505569@nixpkgs.nixlore.dev>
In-Reply-To: <514937@nixpkgs.nixlore.dev>
References: <514937@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514937#issuecomment-4376505569
X-GitHub-Login: Elec3137
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm not against extraPackages functionality, I just think it should be empty by default instead of installing packages by default. Adding these defaults now will install these packages for every existing niri user.

I do think that's unfortunate, it's just that I also think that the initial experience being broken is somewhat more unfortunate.

Hypothetically, I could add a stateVersion check or something to make sure this only happens to new configurations? Although that sounds like an  even worse idea...

---

I'll ask on matrix for some extra opinions, and if I hear nothing different I will change `extraPackages` to be empty by default; at least then new users could see the example packages and use them as a quick starting point.
