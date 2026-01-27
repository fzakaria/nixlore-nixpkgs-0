From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tmuxPlugins.mkTmuxPlugin: enable strictDeps
Date: Tue, 27 Jan 2026 19:20:33 +0000
Message-ID: <484230.c3807064159@nixpkgs.nixlore.dev>
In-Reply-To: <484230@nixpkgs.nixlore.dev>
References: <484230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484230#issuecomment-3807064159
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

All good questions.

I'm not sure about the unstable branch question. The `staging` branch also exists and has many high rebuild changes. I don't think this qualifies, though. 

With regards to overriding, yeah, I think that will work. Or people will contribute their fixed with the inputs. 

Tbh we need some sort of build hook that checks that the plugins can be properly imported. If nothing else, just as a sanity check.
