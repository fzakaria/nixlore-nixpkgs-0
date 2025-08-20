From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nexusmods-app: 0.14.3 -> 0.15.2
Date: Wed, 20 Aug 2025 14:19:55 +0000
Message-ID: <433654.c3206625669@nixpkgs.nixlore.dev>
In-Reply-To: <433654@nixpkgs.nixlore.dev>
References: <433654@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433654#issuecomment-3206625669
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks @corngood for your feedback and approval 🫶 

---

Before merging, I'd ideally like to see:

- [ ] ofborg build `nexusmods-app.tests`
  - [x] [x86_64-linux](https://github.com/NixOS/nixpkgs/pull/433654/checks?check_run_id=48497396721)
  - [ ] [aarch64-linux](https://github.com/NixOS/nixpkgs/pull/433654/checks?check_run_id=48497397821)
  - [x] (I've also built on x86_64-linux locally)
- [x] nixpkgs-review
  - [x] x86_64-linux
  - [x] aarch64-linux
- [x] ACK from co-maintainers (@l0b0)
- [x] ACK from upstream (e.g. @Sewer56)
  - [x] In particular, [regarding](https://github.com/NixOS/nixpkgs/pull/433654#discussion_r2279864623) us vendering a subset of `games.json`
