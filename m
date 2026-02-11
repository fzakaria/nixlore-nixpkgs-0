From: "shimekukuri" <shimekukuri@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nuget-to-json: cannot handle custom feeds
Date: Wed, 11 Feb 2026 15:32:19 +0000
Message-ID: <439338.c3885207439@nixpkgs.nixlore.dev>
In-Reply-To: <439338@nixpkgs.nixlore.dev>
References: <439338@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/439338#issuecomment-3885207439
X-GitHub-Login: shimekukuri
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

"If you guys interested in maintaining authentication support yourself, I had made some modifications to the nuget-to-json.sh script that would work for dev.azure.com feeds, which I could provide as a starting point. I am not sure how different the GitHub packages API is however."

I would greatly appreciate if you did, I'm hoping that we can come up with some extensible solution for this issue in the future. (The issue being that the current buildDotnetModule.fetch-deps is 'too' isolated, I understand that we would like things to be 'pure' but it seems to me that the inability to provide even netrc to fetch-deps is an oversight.) 

If you could give me a good starting point, but I think that I'll likely open an enhancement that allows one to pass credentials into fetch-deps.
