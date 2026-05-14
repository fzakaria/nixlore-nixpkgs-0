From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Modular services tracking
Date: Thu, 14 May 2026 19:47:55 +0000
Message-ID: <428084.c4454186400@nixpkgs.nixlore.dev>
In-Reply-To: <428084@nixpkgs.nixlore.dev>
References: <428084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/428084#issuecomment-4454186400
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Ma27 as much as i support modular services and am trying to support pushing them forward... i can't help but to at least somewhat agree with you

i think it is fine for _some_ modular services to make it into `NixOS/nixpkgs` as long as they aren't disruptive, as previously expressed... but i think i would be beyond careless to _start mass converting services_...

> And I must say, e.g. this `_class = ""` stuff in [nixos search](https://search.nixos.org/options?channel=25.11&query=services#show=option%253Aservices.SystemdJournal2Gelf.enable)

yeah, that is really strong evidence for your point - maybe it shouldn't be so prominent or confusing, or maybe it should be in a separate nixos search instance


> Now, it didn't took much time to find the first review asking for something to be a modular service instead ([#509610 (review)](https://github.com/NixOS/nixpkgs/pull/509610#pullrequestreview-4158230819)) 

i missed the "instead" here, it looked more like an "as well" to me... right? "as well" is fine in my opinion... "instead" is not at all!

> and things being a modular service only ([#508462](https://github.com/NixOS/nixpkgs/pull/508462)).

this is very concerning. if someone doesn't want to write a nixos module at all they should provide that out of tree in their own repo. i 100% agree with you here.

---

thanks for voicing your concerns @Ma27. what do other people think?
