From: "bchmnn" <bchmnn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] isisdl: drop
Date: Wed, 14 Oct 2026 11:12:52 +0000
Message-ID: <573206.c6167040905@nixpkgs.nixlore.dev>
In-Reply-To: <573206@nixpkgs.nixlore.dev>
References: <573206@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573206#issuecomment-6167040905
X-GitHub-Login: bchmnn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@herbetom 

Thanks for the Release Note clarification!

---

isisdl is a small python cli utility which allows students of the TUBerlin to download/sync course material from TUBerlin's Moodle platform "Isis" locally.

---

Oh nice, didn't know about this fork. Seems maintained. Once they create an PyPI release, the upstream could also be changed to that, and isisdl could be kept in nixpkgs.

I'm however not sure about the rules here, though. The fork isn't well-established (yet). What do you say?

Edit: having looked into https://github.com/Kreijstal, it seems they extensively use AI. I'd give this fork some time before adding it as upstream here.
