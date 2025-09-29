From: "jolars" <jolars@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.sidekick-nvim: init at 2025-09-27
Date: Mon, 29 Sep 2025 06:16:49 +0000
Message-ID: <446983.c3345182334@nixpkgs.nixlore.dev>
In-Reply-To: <446983@nixpkgs.nixlore.dev>
References: <446983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446983#issuecomment-3345182334
X-GitHub-Login: jolars
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > I'm not really sure why I'm getting "Nothing to be built" here.
> 
> Vim plugins are not built by hydra, because they cause too many unwanted rebuilds. For hydra, the count of rebuilds means much more than how heavy they are

Thanks, but I meant for my local call of `nixpkgs-review`. Anyway, seems like it was just some problem on my side.
