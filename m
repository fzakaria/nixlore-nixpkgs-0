From: "leona-ya" <leona-ya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/crowdsec: refactor sprint
Date: Wed, 14 Oct 2026 16:40:45 +0000
Message-ID: <535319.r5520768465@nixpkgs.nixlore.dev>
In-Reply-To: <535319@nixpkgs.nixlore.dev>
References: <535319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535319#pullrequestreview-5520768465
X-GitHub-Login: leona-ya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Additionally the commits are structured weirdly. They're not really doing what the (primary) commit message is saying, e.g.

```
nixos/crowdsec: add test
- add tests for crowdsec
- adjust crowdsec-firewall-bouncer to work with crowdsec
- fix permission issue for plugins
```

Fixing the permission issue and fixing functionality is not part of adding a test, but rather belongs in the refactor commit.
If you say that that's too much for you, I can also change that in your branch.

---

Regarding the doc build issues you two encountered. I successfully built a whole NixOS system including the documentation (also with `documentation.nixos.enable = true`).
