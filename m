From: "hsjobeki" <hsjobeki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nodePackages{,_latest}: drop and throw
Date: Wed, 13 May 2026 16:56:12 +0000
Message-ID: <496365.c4443381349@nixpkgs.nixlore.dev>
In-Reply-To: <496365@nixpkgs.nixlore.dev>
References: <496365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496365#issuecomment-4443381349
X-GitHub-Login: hsjobeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

While I understand the situation of node modules i have to admit that I am not very happy how sudden it seems nodePackages was removed.

 There was not prior warning or announcement that I remember seeing.

People and companies still reference them today and will be pretty annoyed when they update to the next release and notice that without warning (lib.warn) or prior communication - (apologies if I am wrong) - their configuration now aborts during evaluation. 

They didn't have time to help on migration for packages that might have been important for them. 
Let's hope everything they need is available in the top-level packages. Usually I remember our policy was to introduce a warning before removal so people have time to migrate.
