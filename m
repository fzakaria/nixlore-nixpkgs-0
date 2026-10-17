From: "Skyb0rg007" <Skyb0rg007@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Lua 5.4 is end of life
Date: Sat, 17 Oct 2026 18:40:15 +0000
Message-ID: <569726.c6238757300@nixpkgs.nixlore.dev>
In-Reply-To: <569726@nixpkgs.nixlore.dev>
References: <569726@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/569726#issuecomment-6238757300
X-GitHub-Login: Skyb0rg007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Now that #569839 is merged, there’s just #570322 left. I’m not sure what the completion criterion for this issue is; @khaneliman has done amazing work going through the packages on Lua <5.5 but I don’t think some random unmaintained package depending on Lua 5.2 should block 26.11.

I checked the CVE database and there aren’t any known issues with the Lua versions we package, so adding a `meta.problem` is probably premature. IMO we should either say #570322 is a release blocker or just close this issue (I vote for the latter).
