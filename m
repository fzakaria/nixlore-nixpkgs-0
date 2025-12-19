From: "JollyDevelopment" <JollyDevelopment@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tribler: init module
Date: Fri, 19 Dec 2025 13:28:48 +0000
Message-ID: <472113.c3675094695@nixpkgs.nixlore.dev>
In-Reply-To: <472113@nixpkgs.nixlore.dev>
References: <472113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472113#issuecomment-3675094695
X-GitHub-Login: JollyDevelopment
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> What could be interesting is a services.tribler.settings option for declarative configuration while also having the option of the current non-declarative configuration
> 
> But this might be implemented in a later pr aswell

Agreed, the next iteration is to take control of the `configuration.json` and be able to have more detailed configs for sure. I just haven't figured out how to implement that yet.

The upstream project does not have a lot of environment variables that can be used. I think it's assumed that users will just interact with the GUI / Settings for control, rather than the more declarative way that nixos does it.

Ideally i'd put in a PR on the upstream project to add more environment variables and let that trickle down rather than just maintain a copy of the configuration.json file.

For now I figured i'd get an MVP service working and iterate from there.
