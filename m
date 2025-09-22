From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vimPlugins.direnv-nvim: init at 2025-08-26
Date: Mon, 22 Sep 2025 11:50:24 +0000
Message-ID: <443817.c3318505104@nixpkgs.nixlore.dev>
In-Reply-To: <443817@nixpkgs.nixlore.dev>
References: <443817@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443817#issuecomment-3318505104
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Neither of them seem to be "official", unfortunately (for our purposes). NotAShelf's one is from the author of nvf (a pretty popular nixified neovim config manager) and has 30 stars, while actionshrimp's one only has 14 stars. On the other hand, actionshrimp's one provides 2 user autocmds (DirenvReady and DirenvNotFound, the latter of which I have found pretty useful), and was most recently committed to on 22nd August, while NotAShelf's one only provides DirenvLoaded, and its last commit is June 9th. There are probably other features that each have over eachother that I haven't used too. So there seems to be an argument either way.
> 
> I suppose the real solution would be to pick one of them and PR any missing features from the other to our chosen one, but yeah it seems like a bit of a toss-up.
> 
> edit: actionshrimp's version supports way more events, actually. From the readme:
> 
> ```
> #### Events fired by the plugin
> 
> The plugin provides a convenience option, `on_direnv_finished`, which provides a simple easy way of running a callback when `direnv` has finished, but you may want a bit more control.
> 
> These plugin fires these, all under the 'User' event, and the 'direnv-nvim' autocmd group:
> 
> - `DirenvNotFound` - when no direnv was found for the current context
> - `DirenvBlocked` - when a direnv was found, but has not been allowed with `direnv allow` yet
> - `DirenvAllowed` - when the direnv has been allowed via the :DirenvAllow function
> - `DirenvStart` - when direnv begins evaluation
> - `DirenvUpdated` - when vim's environment was actually updated by direnv
> - `DirenvReady` - when direnv has finished evaluating - either the env was updated or left unchanged
> ```
> 
> and once again, on the other hand notashelf's version provides statusbar integration and a few other things that actionshrimp's doesn't.
> 
> maybe it's worth me reaching out to the maintainers on both to see if we can merge the two into one awesome plugin? perhaps the original author of direnv.vim too, in case they would like to be involved?

Thank you for the detailed recap!
If you are willing to reach out to both plugin authors, then go for it. I think that it's the best solution.
Maybe we can hold this PR until the situation becomes clearer.
Feel free to ping me if you have new information :)
