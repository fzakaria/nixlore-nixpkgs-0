From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gz-tools: init at 2.0.4
Date: Mon, 11 Aug 2025 11:09:56 +0000
Message-ID: <432725.c3174269093@nixpkgs.nixlore.dev>
In-Reply-To: <432725@nixpkgs.nixlore.dev>
References: <432725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432725#issuecomment-3174269093
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > > > ```
> > > > $ ./result/bin/gz
> > > > I cannot find any available 'gz' command:
> > > > 	* Did you install any Gazebo library?
> > > > 	* Did you set the GZ_CONFIG_PATH environment variable?
> > > > 	    E.g.: export GZ_CONFIG_PATH=$HOME/local/share/gz
> > > > ```
> > > > 
> > > > 
> > > >     
> > > >       
> > > >     
> > > > 
> > > >       
> > > >     
> > > > 
> > > >     
> > > >   
> > > > I guess `GZ_CONFIG_PATH` needs to be set?
> > > 
> > > 
> > > gc does have a cli tool? I only build them as librarys
> > 
> > 
> > Yes. That's why I used `makeWrapper` to inject `ruby` into `PATH`.
> 
> Currently all gc packages are built as librarys. They aren't usable as cli tool.

Then you should probably remove the executable in `$out/bin` in `postInstall`.
