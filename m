From: "bbenne10" <bbenne10@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] rosec: init at 0.0.28
Date: Mon, 25 May 2026 14:26:12 +0000
Message-ID: <519494.c4535000933@nixpkgs.nixlore.dev>
In-Reply-To: <519494@nixpkgs.nixlore.dev>
References: <519494@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519494#issuecomment-4535000933
X-GitHub-Login: bbenne10
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not an expert, but I think this only requires adding `defaultText` to the complaining option to get it to pass the failing checks. 

I stumbled on this MR looking for rosec in nixpkgs (after failing to find it at search.nixpkgs.org). I'd love to see this merged once the changes pass ci builds. It looks like a rather good implementation to my (admittedly pretty green) eyes. Thanks for the implementation. I'll try to test it out here shortly. I'm rebuilding my nix config to change the structure, so it may take a bit of time to get there, but it is in my queue of todos.
