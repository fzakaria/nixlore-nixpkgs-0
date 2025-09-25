From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fix(podman): add mandatory runtime dependencies
Date: Thu, 25 Sep 2025 15:06:51 +0000
Message-ID: <444116.c3334642609@nixpkgs.nixlore.dev>
In-Reply-To: <444116@nixpkgs.nixlore.dev>
References: <444116@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444116#issuecomment-3334642609
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> or through service.podman.enable (which I have on my home-server) and

That is usually the preferred way of doing things but I do not know what out of tree tools like Home-Manager are doing and it might be that they need to adjust after in-tree changes. 

> Since I use home-manager do I need to have virtualisation.podman.enable = true?

In this case no, but sometimes enabling a system service can be required. 

---

I mean in this case it really is not super important but sometimes it can be really necessary that out of tree tools adjust after changes in nixpkgs are done.
