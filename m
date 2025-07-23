From: "Qwerty-Space" <Qwerty-Space@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Module Request: nixos/glance.configFile AND/OR glance.extraConfig
Date: Wed, 23 Jul 2025 16:08:21 +0000
Message-ID: <426790.c3109264099@nixpkgs.nixlore.dev>
In-Reply-To: <426790@nixpkgs.nixlore.dev>
References: <426790@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/426790#issuecomment-3109264099
X-GitHub-Login: Qwerty-Space
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Having to convert from yaml to nix is rather awkward. YAML is easier and faster to write. It's simpler, and more readable, easier to follow. Many applications already use yaml, so allowing people to use it can reduce the learning curve. Using yaml for the configuration allows for a clearer separatien between the nix logic and yaml configuration. Yaml also results in simpler diffs. 

But my main reason is that it took longer to write my configuration, and it was more hassle when using nix. The documention is in yaml, so I had to mentally convert it. Sometimes testing it in the command line to make sure I was doing it correctly. 

It just adds more unnecessary steps when configuring an application, and bloats the config file by quite a lot
