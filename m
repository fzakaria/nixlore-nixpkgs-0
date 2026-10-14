From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Gitea service module proposal: Add "openFirewall" support
Date: Wed, 14 Oct 2026 14:52:36 +0000
Message-ID: <574024.c6171209666@nixpkgs.nixlore.dev>
In-Reply-To: <574024@nixpkgs.nixlore.dev>
References: <574024@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/574024#issuecomment-6171209666
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, but not right now. 

The module lacks an option to configure openssh to work with it and to configure nginx, but for the later a year old PR exists which I wanted to finish a while ago ... 

We are not exposing the plain ports, so we need a module for those things first. I am going to tackle the nginx part, can you take care of the ssh part?
