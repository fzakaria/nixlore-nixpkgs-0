From: "Sighery" <Sighery@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/syncthing-relay: Support private relays
Date: Fri, 31 Jul 2026 22:56:18 +0000
Message-ID: <541149.c5148149060@nixpkgs.nixlore.dev>
In-Reply-To: <541149@nixpkgs.nixlore.dev>
References: <541149@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541149#issuecomment-5148149060
X-GitHub-Login: Sighery
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I would prefer for someone with more Nixpkgs review experience to approve or reject the [`maintainers` enforcement](https://github.com/NixOS/nixpkgs/pull/541149#discussion_r3666927453). I have not tested this PR.

You have marked your review as _Requires changes_, that means it will override any approval given by any other reviewer.

https://github.com/user-attachments/assets/d4d39503-3293-4a53-aae6-1f23401e8fd5

When giving reviews, you can batch them in such a way that you write your comments you think should be blocking, then submit the review as _Request changes_. Then, if you have remarks on things that shouldn't be blocking, you can write a few more comments, and then submit those as _Comment_.

https://github.com/user-attachments/assets/5c24d436-a3ff-4405-ad21-15020f96d8cb

Right now, until you mark your _Request changes_ comments as resolved, you will continue to show up as blocking the PR.

---

I think you brought up a good point with the question of maintainers. I would also like further clarification on the syncthing-relay NixOS module maintainers. Right now no one is set as the maintainer of the module. Should the package mantainers also be set as the maintainers of the module?

But since none of us are authorities on the subject and are just remarks on stuff we'd like more clarification on, I'd keep it as a separate comment that doesn't block the PR.
