From: "GeoffreyFrogeye" <GeoffreyFrogeye@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cfait: init at 0.4.9
Date: Fri, 13 Mar 2026 11:11:22 +0000
Message-ID: <490556.c4054345906@nixpkgs.nixlore.dev>
In-Reply-To: <490556@nixpkgs.nixlore.dev>
References: <490556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490556#issuecomment-4054345906
X-GitHub-Login: GeoffreyFrogeye
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey @repparw ! I also made [a PR to add cfait](https://github.com/NixOS/nixpkgs/pull/481455) which I've been regularly updating, I guess you missed it?

There are a few improvements in that one I would still like to add to nixpkgs, namely:
- Separating `cfait` and `cfait-gui` packages so you don't get unecessary dependencies on a system without GUI
- It runs tests
- It doesn't require sqlite
- Add myself to maintainers
- Update to the latest version

Would you be OK with me making a PR for that? I'm asking because maybe you had a good reason not to do things the same way I did.
