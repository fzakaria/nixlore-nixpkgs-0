From: "graham33" <graham33@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] opencode: 1.1.41 -> 1.1.47
Date: Mon, 02 Feb 2026 14:37:59 +0000
Message-ID: <485439.c3835520359@nixpkgs.nixlore.dev>
In-Reply-To: <485439@nixpkgs.nixlore.dev>
References: <485439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485439#issuecomment-3835520359
X-GitHub-Login: graham33
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I noticed a delay that appears to be due to looking up models.dev information. Perhaps you could be hanging due to lack of connectivity (assuming you're not overriding it to use a local path for the model info)?
