From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Gitea service module proposal: Add "openFirewall" support
Date: Thu, 15 Oct 2026 01:33:53 +0000
Message-ID: <574024.c6182343986@nixpkgs.nixlore.dev>
In-Reply-To: <574024@nixpkgs.nixlore.dev>
References: <574024@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/574024#issuecomment-6182343986
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This means that the SSH port is already being taken care of.

Does that already take care of forwardimg the git user to gitea itself? I think I have more than that in my config. 

> My proposal doesn't involve any proxy server; it is limited to Gitea's own web service.

Well, it will include a proxy server, nginx, so that it can take care of certificates. I don't know when I have some time for that, but that's the plan.
