From: "aciceri" <aciceri@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] helix: add system clipboard support
Date: Fri, 02 Oct 2026 22:01:09 +0000
Message-ID: <545553.c5962160875@nixpkgs.nixlore.dev>
In-Reply-To: <545553@nixpkgs.nixlore.dev>
References: <545553@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545553#issuecomment-5962160875
X-GitHub-Login: aciceri
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry for never answering, I missed your message.

> We could use programs.helix.enable und put some clipboard manager into environment.systemPackages, what do you think?

I'm not big fan of this, also because I use home-manager personally, but I'm not against this, especially if you are going to maintain the module. For instance `program.vim` exists. I think you should add the correct clipboard manager according to which compositor is being used.
