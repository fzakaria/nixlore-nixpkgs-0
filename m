From: "whispersofthedawn" <whispersofthedawn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dotnet: fix Y2026 FileVersion overflow (backport dotnet/dotnet#4043)
Date: Tue, 13 Jan 2026 23:17:55 +0000
Message-ID: <479689.c3746982989@nixpkgs.nixlore.dev>
In-Reply-To: <479689@nixpkgs.nixlore.dev>
References: <479689@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479689#issuecomment-3746982989
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For what it's worth, a new release of dotnet 8/9/10 has just been released (https://github.com/dotnet/dotnet/releases), and I presume it includes the fixes for this. An alternative to this might be to instead update to those?

(I'm unfamiliar with the dotnet workflow, I just happened to stumble on this while looking at staging-next and figured I'd mention it here. No clue what the best course of action is.)
