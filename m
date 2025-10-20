From: "MasterEvarior" <MasterEvarior@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] harper: 0.65.0 -> 0.68.0
Date: Mon, 20 Oct 2025 09:23:48 +0000
Message-ID: <447791.c3421204229@nixpkgs.nixlore.dev>
In-Reply-To: <447791@nixpkgs.nixlore.dev>
References: <447791@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447791#issuecomment-3421204229
X-GitHub-Login: MasterEvarior
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Thank you @smancill, I think that build fails because #439925 was merged and I need to update the hash of the vscode extension too

Yes, exactly. Because the vscode extension uses the harper binary, I have tied the two together. In hindsight I am not sure if this is the best idea, if anybody has any ideas on how to improve this feel free to tell me!

Thanks @smancill and @ddogfoodd   for the update :heart:
